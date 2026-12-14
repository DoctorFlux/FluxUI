local _, ns = ...
local Flux = ns.Flux
local client = Flux.Client
local target = client.isForever and "forever" or client.isLiveMidnight and "retail"
	or client.isAnniversary and "anniversary" or client.isEra and "era"
	or client.isClassic and "classic"
local context = { target = target, disabled = not target, state = {}, L = {} }
ns.MailStorageContext = context
local listeners = {}
local migrationKeys = { "characters", "parcels", "mailboxes", "transfers", "relays", "mailboxLocations" }

function context:On(event, listener)
	local list = listeners[event] or {}
	listeners[event] = list
	list[#list + 1] = listener
end

function context:Emit(event)
	for _, listener in ipairs(listeners[event] or {}) do
		local ok, err = pcall(listener)
		if not ok then
			if geterrorhandler then geterrorhandler()(err) else error(err) end
		end
	end
	if self.logistics and self.logistics.notify then self.logistics.notify(event) end
end

local function LoadDB()
	local root = Flux.Inventory.Store.GetSyncDB()
	root.MailStorage = root.MailStorage or { version = 1, data = {} }
	local mail = root.MailStorage
	if type(mail) == "table" and mail.version == 1 and type(mail.data) == "table" then return mail end
end

local function Copy(value, depth)
	local kind = type(value)
	if kind == "string" or kind == "boolean" or kind == "number" then return value end
	if kind ~= "table" or depth > 24 then return nil, false end
	local result = {}
	for key, child in pairs(value) do
		if type(key) ~= "string" and type(key) ~= "number" then return nil, false end
		local entry, valid = Copy(child, depth + 1)
		if valid == false then return nil, false end
		result[key] = entry
	end
	return result
end

-- WoW loads the legacy root for its owning addon. A normal dependency load
-- imports before login. A late attach can import only into an unused store,
-- where no native mailbox command could be replayed against replaced state.
function context.ImportLegacy(legacy, layout)
	local db = LoadDB()
	if not db then return false, "owner-schema" end
	if db.imported then return true, "already-imported" end
	if legacy == nil then
		if not db.data.layout and type(layout) == "table" then db.data.layout = Copy(layout, 0) end
		return true, "no-legacy-storage"
	end
	if type(legacy) ~= "table" then return false, "legacy-schema" end
	if legacy.serial ~= nil and (type(legacy.serial) ~= "number" or legacy.serial < 0
		or legacy.serial % 1 ~= 0 or legacy.serial == math.huge) then return false, "legacy-schema" end
	for _, key in ipairs(migrationKeys) do
		if legacy[key] ~= nil and type(legacy[key]) ~= "table" then return false, "legacy-schema" end
	end
	for _, map in ipairs({ "characters", "parcels", "transfers", "mailboxes" }) do
		for _, record in pairs(legacy[map] or {}) do
			if type(record) ~= "table" then return false, "legacy-schema" end
		end
	end
	if db.data.serial and db.data.serial > 0 then return false, "owner-storage-in-use" end
	for _, key in ipairs({ "parcels", "mailboxes", "transfers", "relays" }) do
		if next(db.data[key] or {}) then return false, "owner-storage-in-use" end
	end
	if context.MailStorage and context.MailStorage.IsOpen() then return false, "mailbox-open" end
	local copy, valid = Copy(legacy, 0)
	if valid == false then return false, "legacy-schema" end
	for _, mailbox in pairs(copy.mailboxes or {}) do
		for _, entry in pairs(mailbox) do
			if type(entry) ~= "table" or entry.items ~= nil and type(entry.items) ~= "table" then
				return false, "legacy-schema"
			end
			local expires = entry.expiresAt
			if expires ~= nil and (type(expires) ~= "number" or expires ~= expires or math.abs(expires) == math.huge) then
				return false, "legacy-schema"
			end
			-- Older envelope observations can lack attachment metadata. Keep the
			-- envelope available for a fresh scan without projecting unknown stock.
			entry.items = entry.items or {}
			for _, item in pairs(entry.items) do
				if type(item) ~= "table" or item.count ~= nil and (type(item.count) ~= "number"
					or item.count < 0 or item.count % 1 ~= 0) then return false, "legacy-schema" end
			end
		end
	end
	if layout and type(layout) == "table" then copy.layout = Copy(layout, 0) end
	local actor = context.state.characterKey
	local current = actor and db.data.characters and db.data.characters[actor]
	if current and (not copy.characters or not copy.characters[actor]) then
		copy.characters = copy.characters or {}
		copy.characters[actor] = current
	end
	for key, value in pairs(copy) do db.data[key] = value end
	db.imported = 1
	return true, "imported"
end

if not target then return end

Flux.AfterLogin(function()
	local db = LoadDB()
	if not db then return end
	local guid = UnitGUID and UnitGUID("player")
	if issecretvalue and issecretvalue(guid) then guid = nil end
	local fallback = Flux.Inventory.Store.GetCharacterFullName()
	context.state.characterKey = guid or fallback
	if not context.state.characterKey then return end
	context.state.db = { mailStorage = db.data }
	context:Emit("READY")
end)
