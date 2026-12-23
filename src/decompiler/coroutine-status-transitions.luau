-- coroutine-status-transitions.luau
-- Coroutine status transitions: suspended, running, dead. The state
-- machine is easy to mis-recover from bytecode.

local co = coroutine.create(function()
	coroutine.yield(1)
	coroutine.yield(2)
	return 3
end)

assert(coroutine.status(co) == "suspended", "initial status should be suspended")

local ok1, val1 = coroutine.resume(co)
assert(ok1 and val1 == 1, "first resume failed")
assert(coroutine.status(co) == "suspended", "after first yield should be suspended")

local ok2, val2 = coroutine.resume(co)
assert(ok2 and val2 == 2, "second resume failed")
assert(coroutine.status(co) == "suspended", "after second yield should be suspended")

local ok3, val3 = coroutine.resume(co)
assert(ok3 and val3 == 3, "third resume failed")
assert(coroutine.status(co) == "dead", "after return should be dead")