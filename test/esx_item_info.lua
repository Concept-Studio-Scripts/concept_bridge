-- Run from bridge root: lua test/esx_item_info.lua [root/]
-- Return item info on the server.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local player
env.ESX_OBJECT = {GetPlayerFromId = function() return player end, Items = {bread = {label = 'Bread', weight = 2}}}
T.exports['es_extended:getSharedObject'] = env.ESX_OBJECT
local Framework = T.load('modules/framework/es_extended/server.lua')
local info = Framework.GetItemInfo('bread')
assert(info.name == 'bread' and info.label == 'Bread' and info.weight == 2 and info.stack == true, 'a known item has its data')
assert(next(Framework.GetItemInfo('unknown')) == nil, 'an unknown item stays empty')
print('esx_item_info: passed')
