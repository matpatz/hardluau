-- check-coroutine-double-resume-dead.luau
-- Checks resuming a dead coroutine.

local co = coroutine.create(function() end)
coroutine.resume(co)
assert(coroutine.status(co) == "dead", "coroutine should be dead")

local ok, err = coroutine.resume(co)
assert(not ok and type(err) == "string", "resuming dead coroutine should fail")

print("hooray")