-- Run from bridge root: lua test/esx_get_item_empty.lua [root/]
-- Leave out items the player has none of.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local player
env.ESX_OBJECT = {GetPlayerFromId = function() return player end, Items = {bread = {label = 'Bread', weight = 2}}}
T.exports['es_extended:getSharedObject'] = env.ESX_OBJECT
local Framework = T.load('modules/framework/es_extended/server.lua')
player = {getInventory = function() return {{name = 'bread', count = 0}, {name = 'water', count = 3}} end}
assert(#Framework.GetItem(1, 'bread') == 0, 'no row for an item with count 0')
assert(Framework.GetItem(1, 'water')[1].count == 3, 'an owned item is returned')
print('esx_get_item_empty: passed')
