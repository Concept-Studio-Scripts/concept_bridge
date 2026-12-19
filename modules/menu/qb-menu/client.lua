local resourceName = "qb-menu"
if GetResourceState(resourceName) ~= 'started' then return end

---Converts an Ox menu to a QB menu.
---@param id string The menu ID.
---@param menu table The Ox menu data.
---@return table The QB menu data.
function OxToQBMenu(id, menu)
    local qbMenu = {
        {
            header = menu.title,
            isMenuHeader = true,
        }
    }
    for i, v in pairs(menu.options) do
        local button = {
            header = v.title,
            txt = v.description,
            icon = v.icon,
            disabled = v.disabled,
        }

        if v.onSelect then
            button.params = {
                event = "concept_bridge:client:MenuCallback",
                args = {id = id, selected = i, args = v.args, onSelect = v.onSelect},
            }
        elseif v.event or v.serverEvent then
            button.params = {event = v.event or v.serverEvent, isServer = not v.event, args = v.args}
        else
            button.params = {} -- should fix nil errors when no onSelect is provided
        end

        table.insert(qbMenu, button)
    end

    return qbMenu
end

function OpenMenu(id, data, useQBinput)
    if not useQBinput then
        data = OxToQBMenu(id, data)
    end
    exports['qb-menu']:openMenu(data)
    return data
end

GetMenuResourceName = function()
    return resourceName
end