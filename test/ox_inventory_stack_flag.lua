-- Run from bridge root: lua test/ox_inventory_stack_flag.lua [root/]
-- Report ox_inventory items that do not stack.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

T.exports['ox_inventory:Items'] = function(name) return {name = name, stack = name ~= 'id_card'} end
env.LoadResourceFile = function() end
for _, side in ipairs({'server', 'client'}) do
    env.Inventory = {StripPNG = function(name) return name end}
    local Inventory = T.load('modules/inventory/ox_inventory/' .. side .. '.lua')
    assert(Inventory.GetItemInfo('bread').stack == true and Inventory.GetItemInfo('id_card').stack == false, side)
end
print('ox_inventory_stack_flag: passed')
