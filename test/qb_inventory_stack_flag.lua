-- Run from bridge root: lua test/qb_inventory_stack_flag.lua [root/]
-- Correct the stack value of qb-inventory slot items.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

env.GetResourceMetadata = function() return T.version or '2.0.0' end
env.Framework = {Shared = {Items = {bread = {name = 'bread', label = 'Bread'}}}}
env.GetResourceState = function(name) return name == 'qbx_core' and 'missing' or 'started' end
local Inventory = T.load('modules/inventory/qb-inventory/server.lua')
local function slot(unique) return {name = 'x', label = 'X', slot = 1, amount = 1, unique = unique} end
T.exports['qb-inventory:GetItemBySlot'] = function(_, unique) return slot(unique) end
assert(Inventory.GetItemBySlot(1, false).stack == true and Inventory.GetItemBySlot(1, true).stack == false)
print('qb_inventory_stack_flag: passed')
