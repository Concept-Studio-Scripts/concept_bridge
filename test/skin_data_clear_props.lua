-- Run from bridge root: lua test/skin_data_clear_props.lua [root/]
-- Take off hats and glasses that the saved look does not have.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local Utility = T.load('lib/utility/client/utility.lua')
local props = {[0] = 5, [1] = 3}
env.SetPedComponentVariation = function() end
env.SetPedPropIndex = function(_, slot, value) if value >= 0 then props[slot] = value end end
env.ClearPedProp = function(_, slot) props[slot] = nil end
local look = {clothing = {}, props = {}}
for i = 0, 11 do look.clothing[i] = {0, 0} end
for i = 0, 13 do look.props[i] = {-1, -1} end
look.props[1] = {8, 0}
Utility.SetEntitySkinData(1, look)
assert(props[0] == nil and props[1] == 8, 'the hat is off, the glasses are changed')
print('skin_data_clear_props: passed')
