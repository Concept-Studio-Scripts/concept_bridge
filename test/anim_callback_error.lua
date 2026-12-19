-- Run from bridge root: lua test/anim_callback_error.lua [root/]
-- Keep animations running after an error in a callback.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

for _, name in ipairs({'TaskPlayAnim', 'StopAnimTask'}) do env[name] = function() end end
for _, name in ipairs({'DoesEntityExist', 'IsEntityAPed'}) do env[name] = function() return true end end
env.lib.requestAnimDict = function() end
local Anim = T.load('lib/anim/client/client.lua')
local function play(id, done) return Anim.Play(id, 1, 'dict', 'name', nil, nil, 1000, nil, nil, done) end
play('broken', function() error('boom') end)
play('chain', function() play('chain') end)
T.frame()
T.now = 2000
assert(T.frame() == 1 and Anim.Active.broken == nil, 'the loop survives the error')
assert(Anim.Active.chain and Anim.Active.chain.status == 'pending_task' or Anim.Active.chain.status == 'playing', 'the same id plays again')
print('anim_callback_error: passed')
