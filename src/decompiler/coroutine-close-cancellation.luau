-- coroutine-close-cancellation.luau
-- coroutine.close cancels a suspended coroutine. The decompiler must
-- preserve the cancellation semantics and the dead state transition.

local co = coroutine.create(function()
	coroutine.yield(1)
	coroutine.yield(2)
	return 3
end)

-- Resume once to get to suspended state
local ok1, val1 = coroutine.resume(co)
assert(ok1 and val1 == 1, "first resume should yield 1")
assert(coroutine.status(co) == "suspended", "should be suspended")

-- Close the coroutine
local ok2 = coroutine.close(co)
assert(ok2, "close should succeed")
assert(coroutine.status(co) == "dead", "should be dead after close")

-- Resume after close should fail
local ok3, err3 = coroutine.resume(co)
assert(not ok3, "resume after close should fail")

-- Closing an already dead coroutine should succeed
local co2 = coroutine.create(function()
	return 42
end)
coroutine.resume(co2)
local ok4 = coroutine.close(co2)
assert(ok4, "closing dead coroutine should succeed")