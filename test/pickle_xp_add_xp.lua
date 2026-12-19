-- Run from bridge root: lua test/pickle_xp_add_xp.lua [root/]
-- Send AddXP to pickle_xp.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

T.exports['pickle_xp:GetPlayerLevel'] = {level = 1}
env.Skills = {All = {fishing = {}}, AddXP = function() error('the built-in version ran') end}
local Skills = T.load('modules/skills/pickle_xp/server.lua')
assert(Skills.AddXP(1, 'fishing', 25) == true, 'success')
local call = T.called[#T.called]
assert(call.name == 'pickle_xp:AddPlayerXP' and call[2] == 'fishing' and call[3] == 25, 'the XP arrives')
print('pickle_xp_add_xp: passed')
