-- Run from bridge root: lua test/qb_inventory_slot_label.lua [root/]
-- Return the item label from a qb-inventory slot.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

env.GetResourceMetadata = function() return T.version or '2.0.0' end
env.Framework = {Shared = {Items = {bread = {name = 'bread', label = 'Bread'}}}}
env.GetResourceState = function(name) return name == 'qbx_core' and 'missing' or 'started' end
local Inventory = T.load('modules/inventory/qb-inventory/server.lua')
T.exports['qb-inventory:GetItemBySlot'] = {name = 'water_bottle', label = 'Water Bottle', slot = 3}
assert(Inventory.GetItemBySlot(1, 3).label == 'Water Bottle')
print('qb_inventory_slot_label: passed')
