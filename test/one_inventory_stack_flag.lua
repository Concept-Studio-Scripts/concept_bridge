-- Run from bridge root: lua test/one_inventory_stack_flag.lua [root/]
-- Correct the stack value of one_inventory items.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

env.Inventory = {StripPNG = function(name) return name end}
env.LoadResourceFile = function() end
T.exports['one_inventory:GetItemDefinition'] = function(name) return {name = name, unique = name == 'id_card'} end
T.exports['one_inventory:GetSlot'] = function(_, unique) return {name = 'x', unique = unique} end
for _, side in ipairs({'client', 'server'}) do
    local Inventory = T.load('modules/inventory/one_inventory/' .. side .. '.lua')
    assert(Inventory.GetItemInfo('bread').stack == true and Inventory.GetItemInfo('id_card').stack == false, side)
end
assert(env.Inventory.GetItemBySlot(1, false).stack == true and env.Inventory.GetItemBySlot(1, true).stack == false, 'slot')
print('one_inventory_stack_flag: passed')
