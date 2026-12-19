-- Run from bridge root: lua test/qb_remove_by_metadata.lua [root/]
-- Remove the item that has the given metadata.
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
local Framework = T.load('modules/framework/qb-core/server.lua')
player.PlayerData.items = {{name = 'bread', amount = 1, info = {serial = 5}, slot = 1}, {name = 'id_card', amount = 1, info = {serial = 5}, slot = 2}}
assert(Framework.RemoveItem(1, 'id_card', 1, nil, {serial = 5}) and removed.slot == 2, 'the slot of this item')
removed = {}
assert(Framework.RemoveItem(1, 'id_card', 1, nil, {serial = 9}) == false and removed.name == nil, 'no match, nothing removed')
print('qb_remove_by_metadata: passed')
