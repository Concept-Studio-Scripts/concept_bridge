-- Run from bridge root: lua test/qb_input_radio.lua [root/]
-- Show the choices of qb-input radio fields.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

T.load('modules/input/_default/client.lua')
local row = env.QBToOxInput({{text = 'Pay', name = 'pay', type = 'radio', options = {{value = 'cash', text = 'Cash'}, {value = 'bank', text = 'Bank'}}}})[1]
assert(row.type == 'select' and #row.options == 2 and row.options[2].value == 'bank' and row.options[2].label == 'Bank')
print('qb_input_radio: passed')
