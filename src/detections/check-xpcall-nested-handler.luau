-- check-xpcall-nested-handler.luau
-- Checks nested xpcall handler behavior.

local outerHandler = false
local ok = xpcall(function()
    return xpcall(function()
        error("inner")
    end, function()
        return "handled"
    end)
end, function()
    outerHandler = true
    return "outer"
end)

assert(ok == true, "nested xpcall should succeed")
assert(outerHandler == false, "outer handler should not run")

print("hooray")