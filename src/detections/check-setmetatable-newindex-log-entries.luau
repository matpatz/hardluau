-- check-setmetatable-newindex-log-entries.luau
-- Checks __newindex logging behavior.

local log = {}
local proxy = setmetatable({}, {
    __newindex = function(_, key, value)
        table.insert(log, {key = key, value = value})
    end,
})
proxy.a = 1
assert(#log == 1, "__newindex log count mismatch")
assert(log[1].key == "a", "__newindex log mismatch")

print("hooray")