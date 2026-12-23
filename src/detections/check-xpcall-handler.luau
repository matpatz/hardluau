-- check-xpcall-handler.luau
-- Checks xpcall handler invocation and stack state.

local seen = nil
local ok = xpcall(function()
    error("handler check")
end, function(err)
    seen = err
    return true
end)

assert(ok == false, "xpcall handler result should propagate")
assert(type(seen) == "string", "handler did not receive the error")

local ok2 = xpcall(function()
    return "no error"
end, function()
    error("handler should not run")
end)
assert(ok2 == true, "xpcall without error should succeed")

print("hooray")