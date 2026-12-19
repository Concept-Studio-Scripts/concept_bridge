-- Run from bridge root: lua test/ox_stash_items_result.lua [root/]
-- Report ox_inventory stash items that did not fit.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local Inventory = T.load('modules/inventory/ox_inventory/server.lua')

local answers = {false, true}
T.exports['ox_inventory:AddItem'] = function() return table.remove(answers, 1) end
local items = {{item = 'bread', count = 1}, {item = 'water', count = 1}}
assert(not Inventory.AddStashItems('stash', items), 'one refused item is not a success')
answers = {true, true}
assert(Inventory.AddStashItems('stash', items) and not Inventory.AddStashItems('stash', {}), 'all added, and nothing to add')
print('ox_stash_items_result: passed')
