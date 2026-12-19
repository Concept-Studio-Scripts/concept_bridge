-- Run from bridge root: lua test/qs_inventory_stack_flag.lua [root/]
-- Correct the stack value of qs-inventory items.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

env.Inventory = {StripPNG = function(name) return name end}
env.LoadResourceFile = function() end
T.exports['qs-inventory:GetItemList'] = {bread = {name = 'bread'}, id_card = {name = 'id_card', unique = true}}
T.exports['qs-inventory:GetInventory'] = {{name = 'bread', slot = 1, amount = 1}, {name = 'id_card', slot = 2, amount = 1, unique = true}}
for _, side in ipairs({'client', 'server'}) do
    local Inventory = T.load('modules/inventory/qs-inventory/' .. side .. '.lua')
    assert(Inventory.GetItemInfo('bread').stack == true and Inventory.GetItemInfo('id_card').stack == false, side)
end
assert(env.Inventory.GetItemBySlot(1, 1).stack == true and env.Inventory.GetItemBySlot(1, 2).stack == false, 'slot')
print('qs_inventory_stack_flag: passed')
