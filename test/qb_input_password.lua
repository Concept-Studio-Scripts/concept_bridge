-- Run from bridge root: lua test/qb_input_password.lua [root/]
-- Hide the text of password fields.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

T.load('modules/input/_default/client.lua')
local rows = env.QBToOxInput({{text = 'Code', name = 'code', type = 'password'}, {text = 'Name', name = 'name', type = 'text'}})
assert(rows[1].type == 'input' and rows[1].password == true and rows[2].password == nil)
print('qb_input_password: passed')
