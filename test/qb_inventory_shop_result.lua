-- Run from bridge root: lua test/qb_inventory_shop_result.lua [root/]
-- Return true when a qb-inventory shop is registered.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

env.GetResourceMetadata = function() return T.version or '2.0.0' end
env.Framework = {Shared = {Items = {bread = {name = 'bread', label = 'Bread'}}}}
env.GetResourceState = function(name) return name == 'qbx_core' and 'missing' or 'started' end
local Inventory = T.load('modules/inventory/qb-inventory/server.lua')
assert(Inventory.RegisterShop('market', {{name = 'bread', price = 5}}) == true, 'a new shop')
assert(Inventory.RegisterShop('market', {{name = 'bread', price = 5}}) == true, 'a known shop')
print('qb_inventory_shop_result: passed')
