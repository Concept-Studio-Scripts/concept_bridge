---@diagnostic disable: duplicate-set-field
if GetResourceState('qb-doorlock') ~= 'started' then return end

Doorlock = Doorlock or {}

---This will get the closest door to the ped
---@return string | nil
Doorlock.GetClosestDoor = function()
    local ped = PlayerPedId()
    local closestDoor = exports["qb-doorlock"]:GetClosestDoor()
    if type(closestDoor) == 'table' and next(closestDoor) ~= nil then return closestDoor end
    local allDoors = exports["qb-doorlock"]:GetDoorList()
    local pedCoords = GetEntityCoords(ped)
    local door = 0
    local doorDist = 1000.0
    for doorID, data in pairs(allDoors) do
        -- double doors have the coordinates on their wings
        local coords = data.objCoords or data.textCoords or (data.doors and data.doors[1] and data.doors[1].objCoords)
        local dist = coords and #(pedCoords - coords)
        if dist and dist < doorDist then
            door = doorID
            doorDist = dist
        end
    end
    return door
end

---This will get the name of the in use resource.
---@return string
Doorlock.GetResourceName = function()
    return 'qb-doorlock'
end

return Doorlock