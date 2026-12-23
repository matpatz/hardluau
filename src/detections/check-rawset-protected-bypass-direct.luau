-- check-rawset-protected-bypass-direct.luau
-- Checks rawset bypassing __newindex.

local proxy = setmetatable({}, {
    __newindex = function() error("should not fire") end,
})
rawset(proxy, "direct", true)
assert(rawget(proxy, "direct") == true, "rawset bypass mismatch")

print("hooray")