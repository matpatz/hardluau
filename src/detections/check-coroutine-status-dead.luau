-- check-coroutine-status-dead.luau
-- Checks coroutine.status on dead coroutines.

local co = coroutine.create(function() end)
coroutine.resume(co)
assert(coroutine.status(co) == "dead", "dead coroutine status mismatch")

print("hooray")