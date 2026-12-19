---@diagnostic disable: duplicate-set-field

Skills = Skills or {}
local resourceName = "OT_skills"
if GetResourceState(resourceName) ~= 'started' then return end

---This will return the name of the Skills system being used.
---@return string
function Skills.GetResourceName()
    return resourceName
end

---This will return the skill level of the passed skill name.
---@param skillName string
---@return number
function Skills.GetSkillLevel(skillName)
    local skillData = exports.OT_skills:getSkill(skillName)
    return skillData and skillData.level or 0
end

return Skills