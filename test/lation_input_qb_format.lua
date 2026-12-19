-- Run from bridge root: lua test/lation_input_qb_format.lua [root/]
-- Show qb-input dialogs with lation_ui.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

T.load('modules/input/_default/client.lua')
T.exports['lation_ui:input'] = function(data) T.rows = data.options return {'ABC 123', 500} end
local Input = T.load('modules/input/lation_ui/client.lua')
local result = Input.Open('Sell', {inputs = {{text = 'Plate', name = 'plate', type = 'text'}, {text = 'Price', name = 'price', type = 'number'}}}, true)
assert(#T.rows == 2 and T.rows[1].label == 'Plate', 'the fields are shown')
assert(result.plate == 'ABC 123' and result.price == 500, 'answers by name')
print('lation_input_qb_format: passed')
