-- Run from bridge root: lua test/default_inventory_double_event.lua [root/]
-- Send one update event per item change.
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
T.success = true
env.Framework = T.load('modules/framework/qb-core/server.lua')
local Inventory = T.load('modules/inventory/_default/server.lua')
assert(Inventory.AddItem(1, 'bread', 1) and #T.sent == 1, 'one event for an added item')
assert(Inventory.RemoveItem(1, 'bread', 1) and #T.sent == 2, 'one event for a removed item')
print('default_inventory_double_event: passed')
