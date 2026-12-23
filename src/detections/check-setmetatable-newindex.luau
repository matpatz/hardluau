-- check-setmetatable-newindex.luau
-- Checks __newindex metamethod dispatch.

local logged = {}
local proxy = setmetatable({}, {
    __newindex = function(_, key, value)
        logged[key] = value
    end,
})

proxy.field = 42
assert(logged.field == 42, "__newindex mismatch")
assert(rawget(proxy, "field") == nil, "__newindex should not store directly")

print("hooray")