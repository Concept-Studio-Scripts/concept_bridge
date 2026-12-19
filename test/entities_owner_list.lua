-- Run from bridge root: lua test/entities_owner_list.lua [root/]
-- Forget deleted entities of a script.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local ServerEntity = T.load('lib/entities/server/server_entity.lua')
local at = {x = 1, y = 2, z = 3}
T.invoking = 'shop'
ServerEntity.Create({id = 'a', entityType = 'object', model = 'x', coords = at})
ServerEntity.Create({id = 'b', entityType = 'object', model = 'x', coords = at})
ServerEntity.Destroy('a')
T.invoking = 'jobs'
ServerEntity.Create({id = 'a', entityType = 'object', model = 'x', coords = at})
T.fire('onResourceStop', 'shop')
local last = T.sent[#T.sent]
assert(last.name == 'concept_bridge:client:DeleteBulk' and #last[1] == 1 and last[1][1].id == 'b', 'only its own entity is deleted')
assert(ServerEntity.Get('a') and not ServerEntity.Get('b'), 'the other script keeps its entity')
print('entities_owner_list: passed')
