-- Run from bridge root: lua test/ox_inventory_slot.lua [root/]
-- Add ox_inventory items to the given slot.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local Inventory = T.load('modules/inventory/ox_inventory/server.lua')
T.exports['ox_inventory:CanCarryItem'], T.exports['ox_inventory:AddItem'] = true, true
assert(Inventory.AddItem(1, 'bread', 2, 7, {a = 1}))
local call = T.called[#T.called]
assert(call.name == 'ox_inventory:AddItem' and call[4].a == 1 and call[5] == 7, 'metadata and slot arrive')
print('ox_inventory_slot: passed')
