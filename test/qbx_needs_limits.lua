-- Run from bridge root: lua test/qbx_needs_limits.lua [root/]
-- Return the hunger and thirst that are stored.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local meta, money, removed = {}, {cash = 5}, {}
local player = {PlayerData = {citizenid = 'ABC', metadata = meta, money = money, items = {}, charinfo = {}, gang = {name = 'none'}}, Functions = {
    SetMetaData = function(key, value) meta[key] = value end,
    AddItem = function() return T.success end,
    RemoveItem = function(name, count, slot) removed = {name = name, count = count, slot = slot} return T.success ~= false end,
}}
local loaded = true
local function current() return loaded and player or nil end
T.exports['qb-core:GetCoreObject'] = {Shared = {Items = {bread = {name = 'bread', unique = false}, id_card = {name = 'id_card', unique = true}}}, Functions = {GetPlayer = current}}
T.exports['qbx_core:GetPlayer'] = current
local Framework = T.load('modules/framework/qbx_core/server.lua')
meta.hunger, meta.thirst = 90, 95
assert(Framework.AddHunger(1, 30) == 100 and meta.hunger == 100, 'hunger stops at 100')
assert(Framework.AddThirst(1, 30) == 100 and meta.thirst == 100, 'thirst stops at 100')
print('qbx_needs_limits: passed')
