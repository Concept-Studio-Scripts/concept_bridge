-- Run from bridge root: lua test/dhs_banking.lua [root/]
-- Two withdrawals that read the balance at the same time must not both succeed.
local root = arg[1] or './'
local balance = 100
local env = setmetatable({
    GetResourceState = function() return 'started' end,
    exports = {['DHS-BankingSim'] = {}},
    MySQL = {
        -- every read sees the balance from before the first withdrawal, as a parallel request would
        single = {await = function() return {id = 1, balance = 100} end},
        update = {await = function(sql, values)
            if sql:find('balance >= ?', 1, true) and balance < values[3] then return 0 end
            balance = balance - values[1]
            return 1
        end},
    },
}, {__index = _G})
local Banking = assert(loadfile(root .. 'modules/banking/dhs-banking/server.lua', 't', env))()
assert(Banking.RemoveAccountMoney('police', 80) == true and balance == 20, 'the first withdrawal goes through')
assert(Banking.RemoveAccountMoney('police', 80) == false and balance == 20, 'the second one is refused and takes nothing')
assert(Banking.RemoveAccountMoney('police', 20) == true and balance == 0, 'the rest can still be withdrawn')
print('dhs_banking: withdrawal contracts passed')
