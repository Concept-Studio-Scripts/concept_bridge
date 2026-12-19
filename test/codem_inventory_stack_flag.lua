-- Run from bridge root: lua test/codem_inventory_stack_flag.lua [root/]
-- Correct the stack value of codem-inventory items.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

env.Inventory = {StripPNG = function(name) return name end}
env.LoadResourceFile = function() end
T.exports['codem-inventory:GetItemBySlot'] = function(_, unique) return {name = 'x', unique = unique} end
for _, side in ipairs({'client', 'server'}) do
    local Inventory = T.load('modules/inventory/codem-inventory/' .. side .. '.lua')
    Inventory.Items = function() return {bread = {name = 'bread'}, id_card = {name = 'id_card', unique = true}} end
    Inventory.GetImagePath = function() return '' end
    assert(Inventory.GetItemInfo('bread').stack == true and Inventory.GetItemInfo('id_card').stack == false, side)
end
assert(env.Inventory.GetItemBySlot(1, false).stack == true and env.Inventory.GetItemBySlot(1, true).stack == false, 'slot')
print('codem_inventory_stack_flag: passed')
