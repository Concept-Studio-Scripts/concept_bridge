-- Run from bridge root: lua test/logs_discord.lua [root/]
-- Discord takes at most ten embeds per message: a burst of logs goes out in several.
local root = arg[1] or './'
local posts, flush = {}, nil
local env = setmetatable({
    BridgeServerConfig = {LogSystem = 'built-in', WebhookURL = 'https://example.test/hook', EmbedLogo = ''},
    GetInvokingResource = function() return 'shop' end,
    GetCurrentResourceName = function() return 'concept_bridge' end,
    SetTimeout = function(_, fn) flush = fn end,
    json = {encode = function(value) return value end},
    PerformHttpRequest = function(_, _, _, body) posts[#posts + 1] = body.embeds end,
    exports = function() end,
}, {__index = _G})
local Logs = assert(loadfile(root .. 'lib/logs/server/logs.lua', 't', env))()
for i = 1, 23 do Logs.CreateLog('entry ' .. i) end
flush()
assert(#posts == 3 and #posts[1] == 10 and #posts[2] == 10 and #posts[3] == 3, 'no message has more than ten embeds')
assert(posts[1][1].fields[1].value:find('entry 1', 1, true) and posts[3][3].fields[1].value:find('entry 23', 1, true),
    'every entry is sent, in order')
posts = {}
Logs.CreateLog('single')
flush()
assert(#posts == 1 and #posts[1] == 1, 'sent entries are not sent again')
print('logs_discord: webhook batch contracts passed')
