---@diagnostic disable: duplicate-set-field
local resourceName = "lation_ui"
if GetResourceState(resourceName) ~= 'started' then return end

Input = {}

function Input.Open(title, data, isQBFormat, submitText)
    local inputs = data.inputs
    if isQBFormat then
        local returnData = exports.lation_ui:input({title = title, options = QBToOxInput(inputs)})
        if not returnData then return end
        local convertedData = {}
        for i, v in ipairs(inputs) do
            convertedData[v.name] = returnData[i]
        end
        return convertedData
    else
        return exports.lation_ui:input({title = title, options = data})
    end
end

function Input.GetResourceName()
    return resourceName
end

return Input