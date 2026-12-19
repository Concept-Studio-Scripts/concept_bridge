-- Run from bridge root: lua test/default_notify_type.lua [root/]
-- Keep the type of default notifications.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local last
local Notify = T.load('modules/notify/_default/client.lua')
env.lib.notify = function(data) last = data end
Notify.SendNotify('No money', 'error')
assert(last.type == 'error')
Notify.SendNotification('Shop', 'Hello')
assert(last.type == 'inform', 'without a type')
env.Framework = {Notify = function(message, kind) last = {message = message, type = kind} end}
Notify.SendNotification('Shop', 'Done', 'success')
assert(last.type == 'success', 'through the framework')
print('default_notify_type: passed')
