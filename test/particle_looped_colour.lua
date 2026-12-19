-- Run from bridge root: lua test/particle_looped_colour.lua [root/]
-- Colour looped effects.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local calls, asset = {}, nil
local function native(name, result) env[name] = function(...) calls[#calls + 1] = {name = name, asset = asset, ...} if name:find('^Start') then asset = nil end return result end end
env.lib.requestNamedPtfxAsset = function() end
env.UseParticleFxAssetNextCall = function(dict) asset = dict end
for _, name in ipairs({'SetParticleFxNonLoopedColour', 'SetParticleFxLoopedColour', 'RemoveNamedPtfxAsset', 'StopParticleFxLooped', 'RemoveParticleFx', 'RemoveParticleFxFromEntity'}) do native(name) end
for _, name in ipairs({'LoopedAtCoord', 'NonLoopedAtCoord'}) do native('StartParticleFx' .. name, 9) end
for _, name in ipairs({'LoopedOnEntity', 'NonLoopedOnEntity', 'LoopedOnEntityBone', 'NonLoopedOnEntityBone'}) do native('StartNetworkedParticleFx' .. name, 9) end
env.DoesParticleFxLoopedExist = function() return T.exists ~= false end
local function called(name) for _, call in ipairs(calls) do if call.name == name then return call end end end
local at, color = {x = 0, y = 0, z = 0}, {x = 1.0, y = 0.5, z = 0.2}
local Particle = T.load('lib/particles/client/particles.lua')
Particle.CreateOnEntity('core', 'fx', 5, at, at, 1.0, color, true)
local call = called('SetParticleFxLoopedColour')
assert(call and call[1] == 9 and call[3] == 0.5, 'on an entity')
calls = {}
Particle.CreateOnEntityBone('core', 'fx', 5, 1, at, at, 1.0, color, true)
assert(called('SetParticleFxLoopedColour'), 'on a bone')
calls = {}
Particle.Play('core', 'fx', at, at, 1.0, color, true)
assert(called('SetParticleFxLoopedColour'), 'at a place')
print('particle_looped_colour: passed')
