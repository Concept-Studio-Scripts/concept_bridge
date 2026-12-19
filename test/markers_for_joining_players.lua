-- Run from bridge root: lua test/markers_for_joining_players.lua [root/]
-- Show existing markers to players who join later.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local Marker = T.load('lib/markers/server/server.lua')
local at = {x = 1, y = 2, z = 3}
T.fire('concept_bridge:Server:OnPlayerLoaded', 5)
assert(#T.sent == 0, 'nothing to send')
Marker.Create({id = 'a', position = at})
T.fire('concept_bridge:Server:OnPlayerLoaded', 5)
local last = T.sent[#T.sent]
assert(last.name == 'concept_bridge:Client:MarkerBulk' and last.target == 5 and last[1].a.position == at, 'the new player gets the marker')
print('markers_for_joining_players: passed')
