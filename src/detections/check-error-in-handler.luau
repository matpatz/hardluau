-- check-error-in-handler.luau
-- Checks behavior when the xpcall handler itself errors.

local ok, err = xpcall(function()
    error("original")
end, function()
    error("handler failure")
end)

assert(ok == false, "handler error should propagate")
assert(type(err) == "string" and err:find("error in error handling", 1, true) ~= nil, "handler error message mismatch")

print("hooray")