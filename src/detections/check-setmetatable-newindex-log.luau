-- check-setmetatable-newindex-log.luau
-- Checks __newindex logging behavior.

local log = {}
local proxy = setmetatable({}, {
    __newindex = function(_, key, value)
        table.insert(log, {key = key, value = value})
    end,
})

proxy.a = 1
proxy.b = 2
assert(#log == 2, "__newindex log count mismatch")
assert(log[1].key == "a" and log[2].key == "b", "__newindex log mismatch")

print("hooray")