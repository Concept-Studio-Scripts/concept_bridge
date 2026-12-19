-- Run from bridge root: lua test/qb_input_default.lua [root/]
-- Keep the default value of qb-input fields.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

T.load('modules/input/_default/client.lua')
local row = env.QBToOxInput({{text = 'Price', name = 'price', type = 'number', default = 5, placeholder = 'in $'}})[1]
assert(row.default == 5 and row.placeholder == 'in $')
print('qb_input_default: passed')
