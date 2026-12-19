---@diagnostic disable: duplicate-set-field
local resourceName = "ox_lib"
if GetResourceState(resourceName) ~= 'started' then return end

Input = {}

function Input.Open(title, data, isQBFormat, submitText)
    local inputs = data.inputs
    if isQBFormat then
        local convertedData = {}
        local returnData = lib.inputDialog(title, QBToOxInput(inputs))
        if not returnData then return end
        for i, v in ipairs(inputs) do
            convertedData[v.name] = returnData[i] -- (ox_lib answers in the order of the rows)
        end
        return convertedData
    else
        return lib.inputDialog(title, data)
    end
end

function Input.GetResourceName()
    return resourceName
end

return Input