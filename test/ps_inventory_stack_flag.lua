-- Run from bridge root: lua test/ps_inventory_stack_flag.lua [root/]
-- Correct the stack value of ps-inventory slot items.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

env.GetResourceState = function(name) return name == 'qbx_core' and 'missing' or 'started' end
env.Framework = {Shared = {Items = {bread = {name = 'bread'}, id_card = {name = 'id_card'}}}, GetPlayerInventory = function()
    return {{name = 'bread', metadata = {serial = 5}, slot = 1}, {name = 'id_card', metadata = {serial = 5}, slot = 2}}
end}
local Inventory = T.load('modules/inventory/ps-inventory/server.lua')
local function slot(unique) return {name = 'x', label = 'X', slot = 1, amount = 1, unique = unique} end
T.exports['ps-inventory:GetItemBySlot'] = function(_, unique) return slot(unique) end
assert(Inventory.GetItemBySlot(1, false).stack == true and Inventory.GetItemBySlot(1, true).stack == false)
print('ps_inventory_stack_flag: passed')
