-- check-coroutine-status-normal-suspended.luau
-- Checks coroutine.status on suspended coroutines.

local co = coroutine.create(function() coroutine.yield() end)
assert(coroutine.status(co) == "suspended", "fresh coroutine should be suspended")

print("hooray")