-- Run from bridge root: lua test/entities_bulk_heading.lua [root/]
-- Use the heading of entities created in bulk.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local ServerEntity = T.load('lib/entities/server/server_entity.lua')
local at = {x = 1, y = 2, z = 3}
local made = ServerEntity.CreateBulk({{id = 'a', entityType = 'ped', model = 'x', coords = at, heading = 90.0}})
assert(made.a.rotation.z == 90.0, 'the heading becomes the rotation')
print('entities_bulk_heading: passed')
