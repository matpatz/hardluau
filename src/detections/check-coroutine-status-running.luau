-- check-coroutine-status-running.luau
-- Checks coroutine.status on the running coroutine.

local status = coroutine.status(coroutine.running())
assert(status == "running", "running coroutine status mismatch")

print("hooray")