-- check-varargs-forwarding.luau
-- Checks vararg forwarding through helper functions.

local function forward(...)
    return ...
end

local a, b = forward(1, 2)
assert(a == 1 and b == 2, "vararg forwarding mismatch")

local function count(...)
    return select("#", ...)
end

assert(count() == 0, "empty varargs count mismatch")
assert(count(nil) == 1, "nil vararg should count")

print("hooray")