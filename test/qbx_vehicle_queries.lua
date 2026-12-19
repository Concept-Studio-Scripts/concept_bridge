-- Run from bridge root: lua test/qbx_vehicle_queries.lua [root/]
-- Pass plates and ids to the vehicle queries as parameters.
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
local query, values, rows
env.MySQL = {Sync = {fetchAll = function(sql, params) query, values = sql, params or {} return rows end}}
env.json = {decode = function() return {model = 123} end}
rows = {{id = 7, vehicle = 'sultan', plate = "A'B"}}
local vehicle = Framework.IsVehicleOwnedByPlayer(1, "A'B")
assert(vehicle.id == 7 and not query:find("A'B", 1, true) and values[2] == "A'B", 'the plate is a parameter')
assert(Framework.GetOwnedVehicles(1)[1].vehicle == 'sultan' and values[1] == 'ABC', 'the id is a parameter')
loaded = false
assert(#Framework.GetOwnedVehicles(1) == 0 and Framework.IsVehicleOwnedByPlayer(1, 'A') == false, 'no player, no vehicles')
print('qbx_vehicle_queries: passed')
