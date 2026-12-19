-- Run from bridge root: lua test/esx_vehicle_list_query.lua [root/]
-- Return no vehicles for a player who is not loaded.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local player
env.ESX_OBJECT = {GetPlayerFromId = function() return player end, Items = {bread = {label = 'Bread', weight = 2}}}
T.exports['es_extended:getSharedObject'] = env.ESX_OBJECT
local Framework = T.load('modules/framework/es_extended/server.lua')
local query, values, rows
env.MySQL = {Sync = {fetchAll = function(sql, params) query, values = sql, params or {} return rows end}}
env.json = {decode = function() return {model = 123} end}
rows = {{vehicle = '{}', plate = 'AB 1'}}
assert(#Framework.GetOwnedVehicles(1) == 0 and query == nil, 'no player, no query')
player = {getIdentifier = function() return 'char1:abc' end}
assert(Framework.GetOwnedVehicles(1)[1].plate == 'AB 1' and values[1] == 'char1:abc', 'the vehicles of the player')
print('esx_vehicle_list_query: passed')
