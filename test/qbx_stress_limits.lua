-- Run from bridge root: lua test/qbx_stress_limits.lua [root/]
-- Show and return the stress that is stored.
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
meta.stress = 90
assert(Framework.AddStress(1, 40) == 100 and T.sent[1][1] == 100, 'not above 100')
assert(Framework.RemoveStress(1, 150) == 0 and T.sent[2][1] == 0, 'not below 0')
print('qbx_stress_limits: passed')
