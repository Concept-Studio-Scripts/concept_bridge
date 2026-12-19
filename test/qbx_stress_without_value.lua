-- Run from bridge root: lua test/qbx_stress_without_value.lua [root/]
-- Add stress for a player without a stress value.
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
assert(Framework.AddStress(1, 10) == 10 and meta.stress == 10, 'the first stress is added')
print('qbx_stress_without_value: passed')
