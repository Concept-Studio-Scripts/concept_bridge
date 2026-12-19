-- Run from bridge root: lua test/markers_owner_stop.lua [root/]
-- Remove the markers of a stopped script.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local Marker = T.load('lib/markers/server/server.lua')
local at = {x = 1, y = 2, z = 3}
T.invoking = 'shop'
Marker.Create({id = 'a', position = at})
T.invoking = 'jobs'
Marker.Create({id = 'b', position = at})
T.fire('onResourceStop', 'shop')
local last = T.sent[#T.sent]
assert(last.name == 'concept_bridge:Client:MarkerRemoveBulk' and #last[1] == 1 and last[1][1] == 'a', 'only its own marker')
local count = #T.sent
T.fire('onResourceStop', 'shop')
assert(#T.sent == count, 'nothing left to remove')
print('markers_owner_stop: passed')
