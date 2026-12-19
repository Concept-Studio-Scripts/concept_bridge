-- Run from bridge root: lua test/esx_has_item_count.lua [root/]
-- Check the required count in HasItem.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local player
env.ESX_OBJECT = {GetPlayerFromId = function() return player end, Items = {bread = {label = 'Bread', weight = 2}}}
T.exports['es_extended:getSharedObject'] = env.ESX_OBJECT
local Framework = T.load('modules/framework/es_extended/server.lua')
player = {getInventoryItem = function() return {count = 2} end}
assert(Framework.HasItem(1, 'bread') and Framework.HasItem(1, 'bread', 2), 'enough items')
assert(not Framework.HasItem(1, 'bread', 3), 'not enough items')
print('esx_has_item_count: passed')
