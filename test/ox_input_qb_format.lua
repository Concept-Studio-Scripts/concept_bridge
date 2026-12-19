-- Run from bridge root: lua test/ox_input_qb_format.lua [root/]
-- Return qb-input answers from the ox_lib dialog.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

T.load('modules/input/_default/client.lua')
local answer = {'ABC 123', 500}
env.lib.inputDialog = function() return answer end
local Input = T.load('modules/input/ox_lib/client.lua')
local result = Input.Open('Sell', {inputs = {{text = 'Plate', name = 'plate', type = 'text'}, {text = 'Price', name = 'price', type = 'number'}}}, true)
assert(result.plate == 'ABC 123' and result.price == 500, 'answers by name')
answer = nil
assert(Input.Open('Sell', {inputs = {{text = 'Plate', name = 'plate', type = 'text'}, {text = 'Price', name = 'price', type = 'number'}}}, true) == nil, 'cancelled')
print('ox_input_qb_format: passed')
