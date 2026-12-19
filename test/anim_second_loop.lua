-- Run from bridge root: lua test/anim_second_loop.lua [root/]
-- Run one animation loop.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

for _, name in ipairs({'TaskPlayAnim', 'StopAnimTask'}) do env[name] = function() end end
for _, name in ipairs({'DoesEntityExist', 'IsEntityAPed'}) do env[name] = function() return true end end
env.lib.requestAnimDict = function() end
local Anim = T.load('lib/anim/client/client.lua')
local function play(id, done) return Anim.Play(id, 1, 'dict', 'name', nil, nil, 1000, nil, nil, done) end
for i = 1, 4 do
    play('a' .. i)
    T.frame()
    Anim.Stop('a' .. i)
end
play('last')
assert(T.frame() == 1, 'one loop after several stops and starts')
Anim.Stop('last')
T.frame()
assert(T.frame() == 0, 'no loop without animations')
play('again')
assert(T.frame() == 1 and Anim.Active.again.status == 'playing', 'it starts again')
print('anim_second_loop: passed')
