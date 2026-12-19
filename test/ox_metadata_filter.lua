-- Run from bridge root: lua test/ox_metadata_filter.lua [root/]
-- Find items by their metadata.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

env.require = function() return {} end
T.exports['ox_inventory:GetInventoryItems'] = {{name = 'bread', count = 1, metadata = {serial = 5}, slot = 1}, {name = 'bread', count = 1, slot = 2}}
local Framework = T.load('modules/framework/ox_core/server.lua')
local found = Framework.GetItem(1, 'bread', {serial = 5})
assert(#found == 1 and found[1].slot == 1 and #Framework.GetItem(1, 'bread') == 2, 'with and without a filter')
print('ox_metadata_filter: passed')
