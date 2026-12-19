-- Run from bridge root: lua test/qb_inventory_v1_unknown_stash.lua [root/]
-- Open an unregistered stash with qb-inventory v1.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

env.GetResourceMetadata = function() return T.version or '2.0.0' end
env.Framework = {Shared = {Items = {bread = {name = 'bread', label = 'Bread'}}}}
env.GetResourceState = function(name) return name == 'qbx_core' and 'missing' or 'started' end
T.version = '1.2.0'
local Inventory = T.load('modules/inventory/qb-inventory/server.lua')
Inventory.OpenStash(1, 'stash', 'locker')
assert(T.sent[1][1] == 'locker' and T.sent[1][2].slots == 20 and T.sent[1][2].weight == 5000, 'opens with the default size')
print('qb_inventory_v1_unknown_stash: passed')
