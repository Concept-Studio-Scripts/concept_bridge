-- Run from bridge root: lua test/ps_remove_by_metadata.lua [root/]
-- Remove the ps-inventory item that has the given metadata.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

env.GetResourceState = function(name) return name == 'qbx_core' and 'missing' or 'started' end
env.Framework = {Shared = {Items = {bread = {name = 'bread'}, id_card = {name = 'id_card'}}}, GetPlayerInventory = function()
    return {{name = 'bread', metadata = {serial = 5}, slot = 1}, {name = 'id_card', metadata = {serial = 5}, slot = 2}}
end}
local Inventory = T.load('modules/inventory/ps-inventory/server.lua')
T.exports['ps-inventory:RemoveItem'] = true
assert(Inventory.RemoveItem(1, 'id_card', 1, nil, {serial = 5}) and T.called[#T.called][4] == 2, 'the slot of this item')
local calls = #T.called
assert(Inventory.RemoveItem(1, 'id_card', 1, nil, {serial = 9}) == false and #T.called == calls, 'no match, nothing removed')
print('ps_remove_by_metadata: passed')
