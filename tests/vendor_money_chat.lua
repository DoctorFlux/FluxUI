-- Merchant chat shows observed spending and uses denomination icons.
local buySource = (arg and arg[1]) or "Inventory/Restock/Vendor/FluxVendorBuy.lua"
local lines = {}
local env = setmetatable({
    FluxVendorAuto = {},
    GetMoney = function() return 0 end,
    print = function(line) lines[#lines + 1] = line end,
    CreateFrame = function()
        return { RegisterEvent = function() end, SetScript = function() end }
    end,
}, { __index = _G })

local function loadFile(path, environment)
    local chunk = assert(loadfile(path, "t", environment))
    if setfenv then setfenv(chunk, environment) end
    chunk()
end

loadFile("Inventory/Restock/Junk/FluxSellJunk.lua", env)
loadFile(buySource, env)

local gold = "349|TInterface\\MoneyFrame\\UI-GoldIcon:0:0:2:0|t"
local silver = "42|TInterface\\MoneyFrame\\UI-SilverIcon:0:0:2:0|t"
local copper = "36|TInterface\\MoneyFrame\\UI-CopperIcon:0:0:2:0|t"
local amount = gold .. " " .. silver .. " " .. copper
assert(env.FluxVendorAuto.FormatVendorMoney(3494236) == amount)
assert(env.FluxVendorAuto.FormatVendorMoney(5) ==
    "5|TInterface\\MoneyFrame\\UI-CopperIcon:0:0:2:0|t")
assert(env.FluxVendorAuto.FormatVendorMoney(10000) ==
    "1|TInterface\\MoneyFrame\\UI-GoldIcon:0:0:2:0|t " ..
    "0|TInterface\\MoneyFrame\\UI-SilverIcon:0:0:2:0|t " ..
    "0|TInterface\\MoneyFrame\\UI-CopperIcon:0:0:2:0|t")

local function merchantFixture(money)
    local state = { money = money, messages = {}, registered = {}, settings = {} }
    local handler
    local client = setmetatable({
        FluxVendorAuto = { EnsureSettings = function() end },
        FluxRestockSettings = { Get = function() return state.settings end },
        MerchantFrame = { IsShown = function() return state.open end },
        GetMoney = function() return state.money end,
        C_Timer = { After = function() end },
        print = function(message) state.messages[#state.messages + 1] = message end,
        CreateFrame = function()
            return {
                RegisterEvent = function(_, event) state.registered[event] = true end,
                UnregisterEvent = function(_, event) state.registered[event] = nil end,
                SetScript = function(_, script, callback)
                    assert(script == "OnEvent")
                    handler = callback
                end,
            }
        end,
    }, { __index = _G })
    client._G = client
    loadFile(buySource, client)

    state.vendor = client.FluxVendorAuto
    function state:Fire(event)
        if self.registered[event] then handler(nil, event) end
    end
    function state:Open()
        self.open = true
        self:Fire("MERCHANT_SHOW")
    end
    function state:Close()
        self.open = false
        self:Fire("MERCHANT_CLOSED")
    end
    function state:ChangeMoney(delta)
        self.money = self.money + delta
        self:Fire("PLAYER_MONEY")
    end
    return state
end

local prefix = "|cff00ffff[FluxUI]|r Vendor: "
local stock = merchantFixture(5000000)
assert(not stock.registered.PLAYER_MONEY, "no wallet listener outside a vendor visit")
stock:Open()
assert(stock.registered.PLAYER_MONEY, "stock-only vendor visits observe money changes")
stock:ChangeMoney(-10102)
stock.vendor.AddBatchCopper(-10102)
stock:Fire("PLAYER_MONEY")
stock:ChangeMoney(223)
stock.vendor.AddBatchCopper(-9999999)
stock.money = stock.money - 101
stock.vendor.AddBatchCopper(-101)
stock:Fire("PLAYER_MONEY")
stock.money = stock.money - 7
assert(#stock.messages == 0, "stock-only costs are summarized at close")
stock:Close()
local stockSpent = "1|TInterface\\MoneyFrame\\UI-GoldIcon:0:0:2:0|t "
    .. "2|TInterface\\MoneyFrame\\UI-SilverIcon:0:0:2:0|t "
    .. "10|TInterface\\MoneyFrame\\UI-CopperIcon:0:0:2:0|t"
assert(#stock.messages == 1 and stock.messages[1] == prefix .. "spent " .. stockSpent,
    "known quotes never double count actual costs, a rejected quote adds nothing, and close observes a final charge")
assert(not stock.registered.PLAYER_MONEY, "close releases the wallet listener")
stock:ChangeMoney(-20000)
stock:Open()
stock:Close()
assert(#stock.messages == 1, "spending outside a vendor visit does not carry into a reopened vendor")
stock:Open()
stock:ChangeMoney(-5)
stock:Close()
assert(#stock.messages == 2 and stock.messages[2] == prefix .. "spent "
    .. "5|TInterface\\MoneyFrame\\UI-CopperIcon:0:0:2:0|t", "a later visit owns a fresh wallet baseline")

local mixed = merchantFixture(5000000)
mixed.settings.autoSellGray = true
mixed:Open()
mixed.vendor.RunAutoVendorBatch()
mixed.vendor.AddBatchCopper(3494236)
mixed:ChangeMoney(3494236)
mixed:ChangeMoney(-9)
mixed.vendor.AddBatchCopper(-9)
mixed:Close()
assert(#mixed.messages == 1 and mixed.messages[1] == prefix .. "+" .. amount .. ", spent "
    .. "9|TInterface\\MoneyFrame\\UI-CopperIcon:0:0:2:0|t", "larger gains cannot hide a mixed batch's spending")

local unreadable = merchantFixture(nil)
unreadable:Open()
unreadable.vendor.AddBatchCopper(-3494236)
assert(#unreadable.messages == 0, "an unreadable wallet never turns a quote into a charge")
unreadable.money = 5000000
unreadable:Fire("PLAYER_MONEY")
unreadable:ChangeMoney(-3494236)
unreadable:Close()
assert(#unreadable.messages == 1 and unreadable.messages[1] == prefix .. "spent " .. amount,
    "only the observed debit after the wallet becomes readable is reported")

env.FluxVendorAuto.AddBatchCopper(3494236)
assert(lines[1] == prefix .. "+" .. amount)
env.FluxVendorAuto.AddBatchCopper(-3494236)
assert(lines[2] == prefix .. "spent " .. amount)
env.FluxVendorAuto.ReportManualRepairDelta(3494236)
assert(lines[3] == "|cff00ffff[FluxUI]|r Repaired for " .. amount .. ".")

local standaloneLines = {}
local standalone = setmetatable({
    FluxVendorAuto = {},
    print = function(line) standaloneLines[#standaloneLines + 1] = line end,
    CreateFrame = env.CreateFrame,
}, { __index = _G })
loadFile(buySource, standalone)
standalone.FluxVendorAuto.AddBatchCopper(-3494236)
assert(standaloneLines[1] == prefix .. "spent " .. amount)

print("Vendor money chat OK: denominations, stock-only spending, quote deduplication, mixed batches, wallet recovery, final sampling, visit cleanup, manual repair and standalone expenses")
