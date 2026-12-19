-- Run from bridge root: lua test/ot_skills_add_xp.lua [root/]
-- Send AddXP to OT_skills.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

T.exports['OT_skills:getSkill'] = {level = 1}
env.Skills = {All = {fishing = {}}, AddXP = function() error('the built-in version ran') end}
local Skills = T.load('modules/skills/ot_skills/server.lua')
assert(Skills.AddXP(1, 'fishing', 25) == true, 'success')
local call = T.called[#T.called]
assert(call.name == 'OT_skills:addXP' and call[2] == 'fishing' and call[3] == 25, 'the XP arrives')
print('ot_skills_add_xp: passed')
