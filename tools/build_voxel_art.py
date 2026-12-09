"""Build FluxUI's original block-style border sheet and button graphics."""

from pathlib import Path
import struct


ROOT = Path(__file__).resolve().parents[1] / "Texture" / "borders"
CLEAR = (0, 0, 0, 0)
SLOTS = {
    "TL": (211, 1, 227, 18), "TR": (229, 1, 245, 18),
    "BL": (211, 20, 227, 36), "BR": (229, 20, 245, 36),
    "Top": (1, 1, 209, 18), "Bottom": (1, 20, 209, 36),
    "Left": (1, 38, 17, 172), "Right": (19, 38, 35, 172),
}


def write_tga(name, width, height, pixels):
    data = bytes(value for r, g, b, a in pixels for value in (b, g, r, a))
    assert len(data) == width * height * 4
    header = struct.pack("<BBBHHBHHHHBB", 0, 0, 2, 0, 0, 0, 0, 0, width, height, 32, 0x28)
    (ROOT / (name + ".tga")).write_bytes(header + data)


def panel_color(level, alpha, tint):
    if tint:
        return (level, level, level, alpha)
    return (level, max(0, level - 2), max(0, level - 6), alpha)


def edge(side, distance, tint):
    lit_side = side in ("Top", "Left")
    if distance < -4 or distance >= 4:
        shadow = (112, 81, 56, 34, 15, 5, 1)
        index = min(len(shadow) - 1, int(abs(distance)) - 4)
        return panel_color(18, shadow[index], tint)
    if distance < -2:
        return panel_color(39, 255, tint)
    if distance < 0:
        return panel_color(236 if lit_side else 91, 255, tint)
    if distance < 2:
        return panel_color(184 if lit_side else 157, 255, tint)
    return panel_color(126, 255, tint)


def distance(side, x, y):
    if side == "Top":
        return y - 7.5
    if side == "Bottom":
        return 7.5 - y
    if side == "Left":
        return x - 8.5
    return 9 - x


def border_pixel(key, x, y, tint):
    if key in ("Top", "Bottom", "Left", "Right"):
        return edge(key, distance(key, x, y), tint)
    horizontal = "Top" if key[0] == "T" else "Bottom"
    vertical = "Left" if key[1] == "L" else "Right"
    dh, dv = distance(horizontal, x, y), distance(vertical, x, y)
    return edge(horizontal, dh, tint) if dh <= dv else edge(vertical, dv, tint)


def sheet(tint):
    pixels = [CLEAR] * (256 * 256)
    for key, (left, top, right, bottom) in SLOTS.items():
        for y in range(top, bottom):
            start = y * 256 + left
            pixels[start:start + right - left] = [
                border_pixel(key, x - left, y - top, tint) for x in range(left, right)
            ]
    for key, (left, top, right, bottom) in SLOTS.items():
        horizontal = key in ("Top", "Bottom")
        vertical = key in ("Left", "Right")
        for y in range(top, bottom):
            if horizontal or key.endswith("L"):
                pixels[y * 256 + right] = pixels[y * 256 + right - 1]
            if horizontal or key.endswith("R"):
                pixels[y * 256 + left - 1] = pixels[y * 256 + left]
        for x in range(left, right):
            if vertical or key.startswith("T") and not horizontal:
                pixels[bottom * 256 + x] = pixels[(bottom - 1) * 256 + x]
            if vertical or key.startswith("B") and not horizontal:
                pixels[(top - 1) * 256 + x] = pixels[top * 256 + x]
    return pixels


def slot(x, y, state, size=64):
    top_left = min(x, y)
    bottom_right = min(size - 1 - x, size - 1 - y)
    inset = min(top_left, bottom_right)
    corner = min(x, size - 1 - x) + min(y, size - 1 - y)
    if corner < 2:
        return CLEAR
    if state == "plate":
        return (54, 52, 47, 198)
    if state == "rim":
        if inset < 2:
            return panel_color(45, 255, False)
        if inset < 5:
            # The slot is recessed, so the bevel is lit on the far lip.
            return panel_color(96 if top_left <= bottom_right else 166, 255, False)
        if inset < 7:
            return panel_color(71, 255, False)
        return CLEAR
    if state == "pressed" and inset < 9:
        if inset < 2:
            return (52, 54, 55, 255)
        if inset < 6:
            return (229, 239, 226, 255)
        return (153, 169, 154, 255)
    if state == "hover" and 2 <= inset < 6:
        return (220, 223, 222, 188)
    return CLEAR


def preview(x, y, tint):
    left, top, right, bottom = 5, 6, 250, 57
    if not (left - 2 <= x <= right + 2 and top - 2 <= y <= bottom + 2):
        return CLEAR
    distances = ((y - top, "Top"), (bottom - y, "Bottom"), (x - left, "Left"), (right - x, "Right"))
    d, side = min(distances)
    if d < 4:
        return edge(side, d, tint)
    fill = panel_color(87, 255, tint)
    if 15 <= y < 49 and 26 <= x < 230:
        sx, sy = (x - 26) % 34, y - 15
        state = "pressed" if 128 <= x < 162 else "rim"
        pixel = slot(sx, sy, state, 34)
        if not pixel[3]:
            pixel = slot(sx, sy, "plate", 34)
        if pixel[3]:
            r, g, b, alpha = pixel
            rgb = (r, r, r) if tint else (r, g, b)
            blended = tuple((front * alpha + back * (255 - alpha)) // 255
                            for front, back in zip(rgb, fill))
            return (*blended, 255)
    return fill


def main():
    for tint, suffix in ((False, ""), (True, "Tint")):
        write_tga("Voxel" + suffix, 256, 256, sheet(tint))
        write_tga("Preview3" + suffix, 256, 64, (preview(x, y, tint) for y in range(64) for x in range(256)))
    for state, name in (("rim", "Slot"), ("plate", "Plate"), ("pressed", "Pressed"), ("hover", "Hover")):
        write_tga("Voxel" + name, 64, 64, (slot(x, y, state) for y in range(64) for x in range(64)))


if __name__ == "__main__":
    main()
