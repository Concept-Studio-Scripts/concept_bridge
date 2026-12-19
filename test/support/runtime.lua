-- Loads a bridge file with stand-ins for the FiveM functions. Used by the small behaviour tests.
local root = arg[1] or './'
local T = {sent = {}, handlers = {}, threads = {}, called = {}}
local function nothing() end

local env = setmetatable({}, {__index = _G})
T.env = env
env._G = env
env.source = 65535
env.print = nothing
env.locale = function(key) return key end
env.GetResourceState = function() return 'started' end
env.GetCurrentResourceName = function() return 'concept_bridge' end
env.GetInvokingResource = function() return T.invoking end
env.GetGameTimer = function() return T.now or 0 end
env.joaat = function(value) return value end
env.AddEventHandler = function(name, fn)
    T.handlers[name] = T.handlers[name] or {}
    table.insert(T.handlers[name], fn)
end
env.RegisterNetEvent = function(name, fn) if fn then env.AddEventHandler(name, fn) end end
env.TriggerEvent = nothing
env.TriggerClientEvent = function(name, target, ...) T.sent[#T.sent + 1] = {name = name, target = target, ...} end
env.CreateThread = function(fn) T.threads[#T.threads + 1] = coroutine.create(fn) end
env.Wait = function() if coroutine.isyieldable() then coroutine.yield() end end
env.table = setmetatable({clone = function(value)
    local copy = {}
    for key, entry in pairs(value) do copy[key] = entry end
    return copy
end}, {__index = table})
local function vector(x, y, z) return {x = x, y = y, z = z} end
env.vector3, env.vec3 = vector, vector
-- every export call is written down; T.exports['resource:name'] gives the answer
T.exports = {}
env.exports = setmetatable({}, {
    __call = nothing,
    __index = function(_, resource)
        return setmetatable({}, {__index = function(_, name)
            return function(_, ...)
                local key = resource .. ':' .. name
                T.called[#T.called + 1] = {name = key, ...}
                local answer = T.exports[key]
                if type(answer) == 'function' then return answer(...) end
                return answer
            end
        end})
    end,
})
env.lib = {callback = {register = nothing}, string = {random = function() T.id = (T.id or 0) + 1 return 'id' .. T.id end}}
dofile(root .. 'test/support/ox_lib.lua')(env)

--- Load a bridge file. FiveM's `a?.b` and `HASH` syntax is rewritten for stock Lua.
function T.load(path)
    local file = assert(io.open(root .. path, 'rb'))
    local text = file:read('a'):gsub('%?([%.%[])', '%1'):gsub('`([%w_]+)`', "'%1'")
    file:close()
    return assert(load(text, '@' .. path, 't', env))()
end
env.lib.require = function(name) return T.load(name:gsub('^@concept_bridge%.', ''):gsub('%.', '/') .. '.lua') end

function T.fire(name, ...)
    for _, fn in ipairs(T.handlers[name] or {}) do fn(...) end
end

--- Run every thread up to its next Wait. Returns how many are still alive.
function T.frame()
    local alive = {}
    for _, thread in ipairs(T.threads) do
        if coroutine.status(thread) ~= 'dead' then
            coroutine.resume(thread)
            if coroutine.status(thread) ~= 'dead' then alive[#alive + 1] = thread end
        end
    end
    T.threads = alive
    return #alive
end

return T
