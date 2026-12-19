-- Run from bridge root: lua test/draw3d_text.lua [root/]
-- Draw3DHelpText works without a scale, as its 0.35 default says.
local root = arg[1] or './'
local scales, rects = {}, 0
local function nothing() end
local env = setmetatable({
    GetScreenCoordFromWorldCoord = function() return true, 0.5, 0.5 end,
    SetTextScale = function(x) scales[#scales + 1] = x end,
    DrawRect = function() rects = rects + 1 end,
    SetTextFont = nothing, SetTextProportional = nothing, SetTextColour = nothing, SetTextEntry = nothing,
    SetTextCentre = nothing, AddTextComponentString = nothing, DrawText = nothing,
    AddEventHandler = nothing, exports = nothing,
}, {__index = _G})
local Utility = assert(loadfile(root .. 'lib/utility/client/utility.lua', 't', env))()
Utility.Draw3DHelpText({x = 0, y = 0, z = 0}, 'Open')
Utility.Draw3DHelpText({x = 0, y = 0, z = 0}, 'Open', 0.5)
assert(scales[1] == 0.35 and scales[2] == 0.5 and rects == 4, 'the default and an own scale both draw')
print('draw3d_text: scale contracts passed')
