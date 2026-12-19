-- Run from bridge root: lua test/qb_stash_items_result.lua [root/]
-- Report qb-inventory stash items that did not fit.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

env.GetResourceMetadata = function() return T.version or '2.0.0' end
env.Framework = {Shared = {Items = {bread = {name = 'bread', label = 'Bread'}}}}
env.GetResourceState = function(name) return name == 'qbx_core' and 'missing' or 'started' end
local Inventory = T.load('modules/inventory/qb-inventory/server.lua')

local answers = {false, true}
T.exports['qb-inventory:AddItem'] = function() return table.remove(answers, 1) end
local items = {{item = 'bread', count = 1}, {item = 'water', count = 1}}
assert(not Inventory.AddStashItems('stash', items), 'one refused item is not a success')
answers = {true, true}
assert(Inventory.AddStashItems('stash', items) and not Inventory.AddStashItems('stash', {}), 'all added, and nothing to add')
print('qb_stash_items_result: passed')
