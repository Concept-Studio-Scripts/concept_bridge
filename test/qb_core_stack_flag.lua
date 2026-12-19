-- Run from bridge root: lua test/qb_core_stack_flag.lua [root/]
-- Correct the stack value of QBCore items.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local meta, money, removed = {}, {cash = 5}, {}
local player = {PlayerData = {citizenid = 'ABC', metadata = meta, money = money, items = {}, charinfo = {}, gang = {name = 'none'}}, Functions = {
    SetMetaData = function(key, value) meta[key] = value end,
    AddItem = function() return T.success end,
    RemoveItem = function(name, count, slot) removed = {name = name, count = count, slot = slot} return T.success ~= false end,
}}
local loaded = true
local function current() return loaded and player or nil end
T.exports['qb-core:GetCoreObject'] = {Shared = {Items = {bread = {name = 'bread', unique = false}, id_card = {name = 'id_card', unique = true}}}, Functions = {GetPlayer = current}}
T.exports['qbx_core:GetPlayer'] = current
for _, side in ipairs({'server', 'client'}) do
    env.Framework = nil
    local Framework = T.load('modules/framework/qb-core/' .. side .. '.lua')
    assert(Framework.GetItemInfo('bread').stack == true and Framework.GetItemInfo('id_card').stack == false, side)
end
print('qb_core_stack_flag: passed')
