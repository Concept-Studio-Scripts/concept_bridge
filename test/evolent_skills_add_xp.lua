-- Run from bridge root: lua test/evolent_skills_add_xp.lua [root/]
-- Send AddXP to evolent_skills.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

T.exports['evolent_skills:getSkillLevel'] = {level = 1}
env.Skills = {All = {fishing = {}}, AddXP = function() error('the built-in version ran') end}
local Skills = T.load('modules/skills/evolent_skills/server.lua')
assert(Skills.AddXP(1, 'fishing', 25) == true, 'success')
local call = T.called[#T.called]
assert(call.name == 'evolent_skills:addXp' and call[2] == 'fishing' and call[3] == 25, 'the XP arrives')
print('evolent_skills_add_xp: passed')
