-- Run from bridge root: lua test/skills_set_level_limit.lua [root/]
-- Respect the maximum level in SetSkillLevel.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local meta = {}
env.Framework = {GetPlayerMetadata = function(_, key) return meta[key] end, SetPlayerMetadata = function(_, key, value) meta[key] = value end}
local Skills = T.load('modules/skills/_default/server.lua')
Skills.Create('cooking', 10)
Skills.SetSkillLevel(1, 'cooking', 50)
assert(Skills.GetSkillLevel(1, 'cooking') == 10, 'its own maximum')
Skills.SetSkillLevel(1, 'other', 150)
assert(Skills.GetSkillLevel(1, 'other') == 99, '99 for an unknown skill')
print('skills_set_level_limit: passed')
