-- Run from bridge root: lua test/reload_skin_props.lua [root/]
-- Remove props stuck to the player in ReloadSkin.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local Utility = T.load('lib/utility/client/utility.lua')
local deleted = {}
env.PlayerPedId = function() return 1 end
env.GetGamePool = function() return {50, 60} end
env.IsEntityAttachedToEntity = function(from, to) return from == 50 and to == 1 end
env.SetEntityAsMissionEntity, env.DeleteObject = function() end, function() end
env.DeleteEntity = function(entity) deleted[#deleted + 1] = entity end
Utility.GetEntitySkinData, Utility.SetEntitySkinData = function() end, function() end
Utility.ReloadSkin()
assert(#deleted == 1 and deleted[1] == 50, 'only the attached prop is deleted')
print('reload_skin_props: passed')
