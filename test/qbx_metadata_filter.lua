-- Run from bridge root: lua test/qbx_metadata_filter.lua [root/]
-- Find items by their metadata.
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
local Framework = T.load('modules/framework/qbx_core/server.lua')
player.PlayerData.items = {{name = 'bread', amount = 2, info = {serial = 5, quality = 90}, slot = 1}, {name = 'bread', amount = 4, info = {}, slot = 2}}
assert(Framework.GetItemCount(1, 'bread', {serial = 5}) == 2, 'only the matching stack counts')
assert(#Framework.GetItem(1, 'bread', {serial = 5}) == 1 and Framework.GetItemCount(1, 'bread') == 6, 'with and without a filter')
print('qbx_metadata_filter: passed')
