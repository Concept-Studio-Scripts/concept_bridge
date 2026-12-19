-- Run from bridge root: lua test/marker_bulk.lua [root/]
-- CreateBulk sends all its markers in one event, with their data.
local root = arg[1] or './'
local sent = {}
local env = setmetatable({
    GetInvokingResource = function() end,
    GetCurrentResourceName = function() return 'concept_bridge' end,
    AddEventHandler = function() end,
    vector3 = function(x, y, z) return {x = x, y = y, z = z} end,
    TriggerClientEvent = function(name, target, payload) sent[#sent + 1] = {name = name, target = target, payload = payload} end,
    exports = function() end,
    print = function() end,
}, {__index = _G})
local Marker = assert(loadfile(root .. 'lib/markers/server/server.lua', 't', env))()
local at = {x = 1, y = 2, z = 3}
local ids = Marker.CreateBulk({{id = 'a', position = at}, {id = 'broken'}, {id = 'b', position = at}})
assert(#sent == 1 and sent[1].name == 'concept_bridge:Client:MarkerBulk' and sent[1].target == -1, 'one event for all markers')
assert(#sent[1].payload == 2 and sent[1].payload[1].id == 'a' and sent[1].payload[2].position == at, 'the event has the marker data')
assert(#ids == 2 and ids[1] == 'a' and ids[2] == 'b', 'the ids are returned, without the invalid marker')
Marker.CreateBulk({})
assert(#sent == 1, 'nothing to create, nothing sent')
print('marker_bulk: bulk creation contracts passed')
