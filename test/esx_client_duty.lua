-- Run from bridge root: lua test/esx_client_duty.lua [root/]
-- Read onDuty in the client job data.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

T.exports['es_extended:getSharedObject'] = {GetPlayerData = function() return {job = {name = 'police', grade = 1, onDuty = true}} end}
local Framework = T.load('modules/framework/es_extended/client.lua')
assert(Framework.GetPlayerJobData().onDuty == true, 'a player on duty is on duty')
print('esx_client_duty: passed')
