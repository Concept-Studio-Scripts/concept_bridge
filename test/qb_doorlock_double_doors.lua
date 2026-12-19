-- Run from bridge root: lua test/qb_doorlock_double_doors.lua [root/]
-- Find double doors in qb-doorlock.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local position = {}
position.__sub = function(a, b) return setmetatable({x = a.x - b.x}, position) end
position.__len = function(v) return math.abs(v.x) end
local function at(x) return setmetatable({x = x}, position) end
env.PlayerPedId, env.GetEntityCoords = function() return 1 end, function() return at(0) end
T.exports['qb-doorlock:GetDoorList'] = {single = {objCoords = at(9)}, double = {doors = {{objCoords = at(3)}, {objCoords = at(4)}}}, empty = {}}
local Doorlock = T.load('modules/doorlock/qb-doorlock/client.lua')
assert(Doorlock.GetClosestDoor() == 'double', 'the double door is the closest')
print('qb_doorlock_double_doors: passed')
