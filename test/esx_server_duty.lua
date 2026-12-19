-- Run from bridge root: lua test/esx_server_duty.lua [root/]
-- Read onDuty in the server job data.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local player
env.ESX_OBJECT = {GetPlayerFromId = function() return player end, Items = {bread = {label = 'Bread', weight = 2}}}
T.exports['es_extended:getSharedObject'] = env.ESX_OBJECT
local Framework = T.load('modules/framework/es_extended/server.lua')
player = {getJob = function() return {name = 'police', grade = 1, onDuty = true} end}
assert(Framework.GetPlayerJobData(1).onDuty == true, 'a player on duty is on duty')
print('esx_server_duty: passed')
