-- Run from bridge root: lua test/entities_bulk_delete.lua [root/]
-- Delete bulk-removed entities on the clients.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local points, world, nextHandle = {}, {}, 0
env.Utility, env.Bridge = {}, {}
env.lib.points = {new = function(p) p.remove = function() end points[#points + 1] = p return p end}
env.lib.requestModel = function(model) if T.loading then T.loading() end return model end
env.DoesEntityExist = function(entity) return world[entity] ~= nil end
env.CreateObject = function(model) nextHandle = nextHandle + 1 world[nextHandle] = {model = model} return nextHandle end
env.SetEntityRotation = function(entity, _, _, z) world[entity].z = z end
env.DeleteEntity = function(entity) world[entity] = nil end
for _, name in ipairs({'FreezeEntityPosition', 'SetModelAsNoLongerNeeded', 'SetEntityAsMissionEntity'}) do env[name] = function() end end
local ClientEntity = T.load('lib/entities/client/client_entity.lua')
local function count() local n = 0 for _ in pairs(world) do n = n + 1 end return n end
local box = ClientEntity.Create({id = 'box', entityType = 'object', model = 'prop_a', coords = {x = 0, y = 0, z = 0}})
points[1].onEnter()
assert(count() == 1, 'the object is there')
T.fire('concept_bridge:client:DeleteBulk', {{id = 'box'}})
assert(count() == 0 and ClientEntity.Get('box') == nil, 'the object is gone')
print('entities_bulk_delete: passed')
