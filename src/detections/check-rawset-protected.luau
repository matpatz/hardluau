-- check-rawset-protected.luau
-- Checks rawset on tables with __newindex.

local proxy = setmetatable({}, {
    __newindex = function()
        error("should not fire")
    end,
})

rawset(proxy, "bypassed", true)
assert(rawget(proxy, "bypassed") == true, "rawset should bypass __newindex")

print("hooray")