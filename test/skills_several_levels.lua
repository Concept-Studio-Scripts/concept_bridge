-- Run from bridge root: lua test/skills_several_levels.lua [root/]
-- Gain several levels from one large XP reward.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local meta = {}
env.Framework = {GetPlayerMetadata = function(_, key) return meta[key] end, SetPlayerMetadata = function(_, key, value) meta[key] = value end}
local Skills = T.load('modules/skills/_default/server.lua')
local second, third = Skills.GetXPRequiredForLevel(2), Skills.GetXPRequiredForLevel(3)
local _, level, rest = Skills.AddXP(1, 'fishing', second + third + 5)
assert(level == 3 and rest == 5, 'two levels and the rest')
Skills.Create('cooking', 2)
_, level = Skills.AddXP(1, 'cooking', 1000000)
assert(level == 2, 'not above the maximum level')
print('skills_several_levels: passed')
