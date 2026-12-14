"""Build local FluxUI archives from the working tree's runtime files."""

import argparse
import posixpath
import re
from pathlib import Path, PurePosixPath
from tempfile import NamedTemporaryFile
from xml.etree import ElementTree
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo


ADDON = "_FluxUI"
TOC = ADDON + ".toc"
INTERFACES = {
    "retail": (120105, 120100),
    "forever": (16001,),
    "classic": (50504,),
    "anniversary": (20506,),
    "era": (11509,),
}
ASSET_ROOTS = {"Assets", "Media", "Texture"}
ASSET_TYPES = {
    ".blp", ".tga", ".png", ".jpg", ".jpeg", ".tif", ".tiff",
    ".ttf", ".otf", ".wav", ".mp3", ".ogg", ".m2", ".skin",
}
NOTICE = re.compile(r"license|licence|copying|notice|\bofl\b", re.IGNORECASE)
INTERFACE_LINE = re.compile(r"^## Interface:[ \t]*([\d, \t]+)$", re.MULTILINE)


def archive_path(value):
    name = posixpath.normpath(value.replace("\\", "/"))
    if name in {".", ".."} or name.startswith(("/", "../")) or ":" in name:
        raise ValueError(f"Path outside the addon: {value}")
    return name


def source_file(root, name):
    path = root
    for part in PurePosixPath(name).parts:
        child = path / part
        if not path.is_dir() or part not in {entry.name for entry in path.iterdir()}:
            raise ValueError(f"Missing or incorrectly cased runtime path: {name}")
        path = child
    if not path.is_file() or not path.resolve().is_relative_to(root):
        raise ValueError(f"Invalid runtime file: {name}")
    return path


def runtime_files(root, manifest):
    files = set()
    bindings = re.findall(r"^## Bindings:\s*([^\n]+)$", manifest, re.MULTILINE)
    entries = [re.split(r"\s+\[", line.strip(), maxsplit=1)[0]
               for line in manifest.splitlines() if line.strip() and not line.lstrip().startswith("#")]
    if not entries:
        raise ValueError("The manifest has no runtime files")
    remaining = [archive_path(entry.strip()) for entry in [*entries, *bindings]]
    while remaining:
        name = remaining.pop()
        if name in files:
            continue
        path = source_file(root, name)
        files.add(name)
        if path.suffix.lower() == ".xml":
            for node in ElementTree.parse(path).iter():
                reference = node.get("file")
                if reference and node.tag.rsplit("}", 1)[-1] in {"Script", "Include"}:
                    relative = posixpath.join(posixpath.dirname(name), reference.replace("\\", "/"))
                    remaining.append(archive_path(relative))

    module_roots = {name.split("/", 1)[0] for name in files if "/" in name}
    for directory in sorted(module_roots | ASSET_ROOTS | {"licenses"}):
        for path in (root / directory).rglob("*"):
            if not path.is_file():
                continue
            if directory == "licenses" or path.suffix.lower() in ASSET_TYPES or NOTICE.search(path.name):
                name = path.relative_to(root).as_posix()
                files.add(source_file(root, name).relative_to(root).as_posix())
    return sorted(files)


def build(root, output, target, manifest, files):
    interface = ", ".join(str(number) for number in INTERFACES[target])
    packaged_manifest = INTERFACE_LINE.sub(f"## Interface: {interface}", manifest, count=1).encode("utf-8")
    destination = output / f"FluxUI-{target}.zip"
    with NamedTemporaryFile(dir=output, suffix=".zip", delete=False) as handle:
        temporary = Path(handle.name)
    try:
        with ZipFile(temporary, "w") as archive:
            entries = [(TOC, packaged_manifest)]
            entries.extend((name, (root / name).read_bytes()) for name in files)
            for name, content in entries:
                record = ZipInfo(f"{ADDON}/{name}")
                record.create_system = 3
                record.external_attr = 0o100644 << 16
                archive.writestr(record, content, compress_type=ZIP_DEFLATED, compresslevel=6)
        with ZipFile(temporary) as archive:
            expected = [f"{ADDON}/{name}" for name, _ in entries]
            if archive.namelist() != expected:
                raise ValueError(f"File list differs in {target} ZIP")
            for (name, content), member in zip(entries, expected):
                if archive.read(member) != content:
                    raise ValueError(f"Incorrect payload in {target} ZIP: {name}")
        temporary.replace(destination)
    finally:
        temporary.unlink(missing_ok=True)
    print(f"{destination} ({len(entries)} files, interface {interface})")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--target", choices=["all", *INTERFACES], default="all")
    parser.add_argument("--output", type=Path, required=True, help="Directory for the ZIP archives")
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[1]
    output = args.output.resolve()
    manifest = (root / TOC).read_text(encoding="utf-8-sig")
    interface_lines = INTERFACE_LINE.findall(manifest)
    if len(interface_lines) != 1:
        raise ValueError(f"Expected a single interface declaration in {TOC}")
    advertised = {int(number) for number in re.findall(r"\d+", interface_lines[0])}
    targets = INTERFACES if args.target == "all" else (args.target,)
    for target in targets:
        if not set(INTERFACES[target]) <= advertised:
            raise ValueError(f"{TOC} does not advertise the required interfaces for {target}")
    files = runtime_files(root, manifest)
    output.mkdir(parents=True, exist_ok=True)
    for target in targets:
        build(root, output, target, manifest, files)


if __name__ == "__main__":
    main()
