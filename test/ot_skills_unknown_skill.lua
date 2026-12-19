-- Run from bridge root: lua test/ot_skills_unknown_skill.lua [root/]
-- Return level 0 for an unknown OT_skills skill.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

for _, side in ipairs({'server', 'client'}) do
    T.exports['OT_skills:getSkill'] = nil
    local Skills = T.load('modules/skills/ot_skills/' .. side .. '.lua')
    assert(Skills.GetSkillLevel('a', 'b') == 0, side)
    T.exports['OT_skills:getSkill'] = {level = 4}
    assert(Skills.GetSkillLevel('a', 'b') == 4, side)
end
print('ot_skills_unknown_skill: passed')
