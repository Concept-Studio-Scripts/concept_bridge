-- Run from bridge root: lua test/skills_client_xp_default.lua [root/]
-- Return 0 XP on the client for an untrained skill.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

env.Bridge = {Framework = {GetPlayerMetaData = function() return {cooking = {level = 2}} end}}
local Skills = T.load('modules/skills/_default/client.lua')
assert(Skills.GetXP('fishing') == 0 and Skills.GetXP('cooking') == 0 and Skills.GetSkillLevel('fishing') == 1)
print('skills_client_xp_default: passed')
