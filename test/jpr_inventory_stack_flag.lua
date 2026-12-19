-- Run from bridge root: lua test/jpr_inventory_stack_flag.lua [root/]
-- Correct the stack value of jpr-inventory items.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local function slot(unique) return {name = 'x', label = 'X', slot = 1, amount = 1, unique = unique} end
env.Framework = {Shared = {Items = {bread = {name = 'bread'}, id_card = {name = 'id_card', unique = true}}}}
local Inventory = T.load('modules/inventory/jpr-inventory/server.lua')
T.exports['jpr-inventory:GetItemBySlot'] = function(_, unique) return slot(unique) end
assert(Inventory.GetItemBySlot(1, false).stack == true and Inventory.GetItemBySlot(1, true).stack == false, 'server slot')
env.Inventory.GetImagePath = function() end
env.LoadResourceFile = function() end
env.Inventory.StripPNG = function(name) return name end
Inventory = T.load('modules/inventory/jpr-inventory/client.lua')
assert(Inventory.GetItemInfo('bread').stack == true and Inventory.GetItemInfo('id_card').stack == false, 'client item')
print('jpr_inventory_stack_flag: passed')
