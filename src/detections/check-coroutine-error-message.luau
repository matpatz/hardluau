-- check-coroutine-error-message.luau
-- Checks coroutine error message propagation.

local co = coroutine.create(function()
    error("test error")
end)

local ok, err = coroutine.resume(co)
assert(not ok and type(err) == "string" and err:find("test error", 1, true) ~= nil, "coroutine error message mismatch")

print("hooray")