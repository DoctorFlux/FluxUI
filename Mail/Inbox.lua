local _, ns = ...
local Flux = ns.Flux
local Mail = Flux.Mail
local Inbox = {}
Mail.Inbox = Inbox

-- TSM moves the native MailFrame off screen while its Mailing UI owns the mailbox.
function Mail.HasExternalMailboxOwner()
	if not (MailFrame and MailFrame:IsShown()) then return end
	local api = _G.TSM_API
	local isVisible = api and api.IsUIVisible
	if type(isVisible) ~= "function" then return end
	local ok, visible = pcall(isVisible, "MAILING")
	return ok and not (issecretvalue and issecretvalue(visible)) and visible == true
end

local generation, observers = 0, {}
local open, queued, scan, snapshot
local CALLS_PER_SLICE = 24
local auctionKinds = {
	AHWon = "won", AHSuccess = "sale", AHCancelled = "auctionReturn",
	AHExpired = "auctionReturn", AHOutbid = "outbid",
}

local function Available()
	return GetInboxNumItems ~= nil and GetInboxHeaderInfo ~= nil and GetInboxItem ~= nil and GetInboxItemLink ~= nil
end
Inbox.IsAvailable = Available

local function Header(index)
	local packageIcon, stationery, sender, subject, money, cod, days, items, read, returned, _, _, gm =
		GetInboxHeaderInfo(index)
	if issecretvalue and (issecretvalue(sender) or issecretvalue(subject) or issecretvalue(money)
		or issecretvalue(cod) or issecretvalue(days) or issecretvalue(items) or issecretvalue(returned)
		or issecretvalue(gm)) then return end
	if type(days) ~= "number" or type(subject) ~= "string" then return end
	if not (issecretvalue and issecretvalue(read)) then read = read == true else read = nil end
	if issecretvalue then
		if issecretvalue(packageIcon) then packageIcon = nil end
		if issecretvalue(stationery) then stationery = nil end
	end
	return {
		index = index, sender = sender, subject = subject, money = money or 0, cod = cod or 0,
		days = days, items = items, read = read, returned = returned, gm = gm,
		texture = not gm and packageIcon or stationery,
	}
end

local function Attachment(index, slot)
	local name, id, texture, quantity, quality = GetInboxItem(index, slot)
	if issecretvalue and (issecretvalue(name) or issecretvalue(id) or issecretvalue(texture)
		or issecretvalue(quantity) or issecretvalue(quality)) then return nil, 1 end
	if type(name) ~= "string" or type(quantity) ~= "number" or quantity <= 0 then return nil, 1 end
	local link = GetInboxItemLink(index, slot)
	if issecretvalue and issecretvalue(link) then return nil, 2 end
	return { slot = slot, name = name, itemID = id, texture = texture, quality = quality, quantity = quantity, link = link }, 2
end

local function Kind(row)
	if Mail.IsStorageMail(row.index, row.subject, row.sender, row.money, row.cod, row.returned, row.gm) then
		return "storage"
	end
	if row.returned then return "returned" end
	if row.subject:match("^FL%-NET%-%d+%-%d+$")
		or Mail.IsDisenchantShipment and Mail.IsDisenchantShipment(row.subject) then return "shipment" end
	if Mail.AccountTransferReceipts and Mail.AccountTransferReceipts.IsTrackedSubject(row.subject) then return "transfer" end
	return Mail.GetMailType and auctionKinds[Mail.GetMailType(row.subject)] or "ordinary"
end

local function FinishEnvelope(job)
	local row = job.envelope
	if row then
		row.complete = not row.items or row.items == 0
			or type(row.items) == "number" and #row.attachments == row.items
		job.envelopes[#job.envelopes + 1] = row
	end
	job.envelope, job.slot = nil, nil
	job.index = job.index + 1
end

local function Step(job)
	if scan ~= job or not open or not next(observers) then return end
	local calls = 0
	while job.index <= job.loaded and calls < CALLS_PER_SLICE - 1 do
		if job.slot then
			local item, cost = Attachment(job.index, job.slot)
			local row = job.envelope
			if item then row.attachments[#row.attachments + 1] = item end
			calls = calls + cost
			job.slot = job.slot + 1
			if job.slot > job.limit or #row.attachments == row.items then FinishEnvelope(job) end
		else
			local row = Header(job.index)
			calls = calls + 1
			job.envelope = row
			if row then
				row.kind = Kind(row)
				row.attachments = {}
			end
			if row and row.kind ~= "storage" and row.items and row.items ~= 0 then job.slot = 1
			else FinishEnvelope(job) end
		end
	end
	if job.index <= job.loaded then
		Flux.Timer.After(0, function() Step(job) end)
		return
	end
	scan = nil
	snapshot = { generation = job.generation, envelopes = job.envelopes, loaded = job.loaded, total = job.total }
	for _, observer in pairs(observers) do observer(snapshot) end
end

local function Queue()
	if not open or not Available() or not next(observers) or queued or scan then return end
	local wake = generation
	queued = wake
	Flux.Timer.After(0.10, function()
		if queued ~= wake then return end
		queued = nil
		if not open or not next(observers) then return end
		local count, total = GetInboxNumItems()
		if issecretvalue and (issecretvalue(count) or issecretvalue(total)) then return end
		if type(count) ~= "number" or count < 0 or count % 1 ~= 0 then return end
		scan = { generation = generation, index = 1, loaded = count, total = total,
			limit = ATTACHMENTS_MAX_RECEIVE or 16, envelopes = {} }
		Step(scan)
	end)
end

function Inbox.GetSnapshot()
	return snapshot
end

function Inbox.Observe(key, callback)
	observers[key] = callback
	if callback and snapshot then callback(snapshot) end
	if not next(observers) then scan = nil
	elseif not snapshot then Queue() end
end

function Inbox.Refresh()
	generation = generation + 1
	scan, snapshot = nil, nil
	Queue()
end

local function SameAttachment(index, item)
	local live = Attachment(index, item.slot)
	return live and live.name == item.name and live.itemID == item.itemID
		and live.quantity == item.quantity and live.link == item.link
end

function Inbox.MatchesEnvelope(envelope, money, count, attachments, removed)
	if not open then return false end
	local live = Header(envelope.index)
	if not live or live.sender ~= envelope.sender or live.subject ~= envelope.subject
		or live.money ~= money or live.cod ~= envelope.cod or (live.items or 0) ~= count
		or live.returned ~= envelope.returned or live.gm ~= envelope.gm or Kind(live) ~= envelope.kind then return false end
	for _, attachment in pairs(attachments) do
		if attachment.slot ~= removed and not SameAttachment(envelope.index, attachment) then return false end
	end
	return true
end

function Inbox.Verify(observed, envelope, item)
	if not open or not observed or observed ~= snapshot or observed.generation ~= generation then return false end
	if item then return Inbox.MatchesEnvelope(envelope, envelope.money, envelope.items or 0, {item}) end
	if not envelope.complete then return false end
	return Inbox.MatchesEnvelope(envelope, envelope.money, envelope.items or 0, envelope.attachments)
end

local function IsMailInteraction(interaction)
	local types = Enum and Enum.PlayerInteractionType
	return types and types.MailInfo ~= nil and interaction == types.MailInfo
end

function Inbox.RegisterMailboxEvents(onOpen, onClose)
	Flux.Events.Register("MAIL_SHOW", onOpen)
	Flux.Events.Register("MAIL_CLOSED", onClose)
	Flux.Events.Register("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", function(_, interaction)
		if IsMailInteraction(interaction) then onOpen() end
	end)
	Flux.Events.Register("PLAYER_INTERACTION_MANAGER_FRAME_HIDE", function(_, interaction)
		if IsMailInteraction(interaction) then onClose() end
	end)
end

Inbox.RegisterMailboxEvents(function()
	if not open then open = true; Inbox.Refresh()
	elseif not snapshot then Queue() end
end, function()
	if not open then return end
	open, queued = nil, nil
	Inbox.Refresh()
end)
Flux.Events.Register("MAIL_INBOX_UPDATE", Inbox.Refresh)
