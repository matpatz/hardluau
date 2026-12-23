-- check-xpcall-nested-handler-skip.luau
-- Checks nested xpcall where outer handler is skipped.

local outerHandler = false
xpcall(function()
    return xpcall(function() error("inner") end, function() return "handled" end)
end, function()
    outerHandler = true
end)
assert(outerHandler == false, "outer handler should not run")

print("hooray")