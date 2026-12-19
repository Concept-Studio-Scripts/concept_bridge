-- Run from bridge root: lua test/esx_vehicle_owner_query.lua [root/]
-- Find an owned vehicle by plate.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local player
env.ESX_OBJECT = {GetPlayerFromId = function() return player end, Items = {bread = {label = 'Bread', weight = 2}}}
T.exports['es_extended:getSharedObject'] = env.ESX_OBJECT
local Framework = T.load('modules/framework/es_extended/server.lua')
local query, values, rows
env.MySQL = {Sync = {fetchAll = function(sql, params) query, values = sql, params or {} return rows end}}
env.json = {decode = function() return {model = 123} end}
rows = {{vehicle = '{}', plate = "AB'1"}}
assert(Framework.IsVehicleOwnedByPlayer(1, "AB'1") == false and query == nil, 'no player, no query')
player = {getIdentifier = function() return 'char1:abc' end}
local vehicle = Framework.IsVehicleOwnedByPlayer(1, "AB'1")
assert(vehicle.vehicle == 123 and vehicle.plate == "AB'1", 'the vehicle is found')
assert(not query:find('id,') and not query:find("AB'1", 1, true), 'no id column and no value in the SQL text')
assert(values[1] == 'char1:abc' and values[2] == "AB'1", 'the values are parameters')
print('esx_vehicle_owner_query: passed')
