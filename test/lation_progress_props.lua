-- Run from bridge root: lua test/lation_progress_props.lua [root/]
-- Show several props with lation_ui.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

local data
T.exports['lation_ui:progressBar'] = function(options) data = options return true end
local ProgressBar = T.load('modules/progressbar/lation_ui/client.lua')
ProgressBar.Open({prop = {{model = 'cup'}, {model = 'plate'}}})
assert(data.prop[1].model == 'cup' and data.prop[2].model == 'plate', 'a list of props')
ProgressBar.Open({prop = {model = 'cup'}})
assert(data.prop[1].model == 'cup', 'one prop')
print('lation_progress_props: passed')
