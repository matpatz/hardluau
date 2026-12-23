-- check-xpcall-handler-return.luau
-- Checks xpcall handler return values.

local ok, result = xpcall(function()
    error("test")
end, function(err)
    return "handled"
end)

assert(ok == false and result == "handled", "xpcall handler return mismatch")

print("hooray")