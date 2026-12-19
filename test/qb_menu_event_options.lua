-- Run from bridge root: lua test/qb_menu_event_options.lua [root/]
-- Run event options in qb-menu.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

T.load('modules/menu/qb-menu/client.lua')
local menu = env.OxToQBMenu('shop', {title = 'Shop', options = {{title = 'Open', event = 'shop:open', args = 1}, {title = 'Buy', serverEvent = 'shop:buy', args = 2}, {title = 'Text'}}})
assert(menu[2].params.event == 'shop:open' and menu[2].params.isServer == false and menu[2].params.args == 1, 'client event')
assert(menu[3].params.event == 'shop:buy' and menu[3].params.isServer == true and menu[3].params.args == 2, 'server event')
assert(next(menu[4].params) == nil, 'plain text')
print('qb_menu_event_options: passed')
