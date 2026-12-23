-- check-coroutine-yield-values.luau
-- Checks coroutine yield/resume value passing.

local co = coroutine.create(function()
    local received = coroutine.yield("sent")
    return received
end)

local ok, sent = coroutine.resume(co)
assert(ok and sent == "sent", "yield value mismatch")

local ok2, received = coroutine.resume(co, "echo")
assert(ok2 and received == "echo", "resume value mismatch")

local ok3 = coroutine.resume(co)
assert(ok3 == false, "resuming past the end should fail")

print("hooray")