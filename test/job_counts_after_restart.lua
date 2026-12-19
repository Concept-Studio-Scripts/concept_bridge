-- Run from bridge root: lua test/job_counts_after_restart.lua [root/]
-- Count the jobs of players who are already online.
local T = dofile((arg[1] or './') .. 'test/support/runtime.lua')
local env = T.env

env.GlobalState = {}
local Framework = T.load('modules/framework/_default/server.lua')
Framework.GetPlayers = function() return {1, 2, 3} end
Framework.GetPlayerJobData = function(src) return src < 3 and {jobName = 'police'} or {} end
T.frame()
T.frame()
assert(Framework.GetJobCount('police') == 2 and env.GlobalState.jobcounts.police == 2, 'players online at the start are counted')
assert(T.frame() == 0, 'the check runs once')
print('job_counts_after_restart: passed')
