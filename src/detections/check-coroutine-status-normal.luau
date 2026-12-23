-- check-coroutine-status-normal.luau
-- Checks coroutine.status on suspended coroutines.

local co = coroutine.create(function()
    coroutine.yield()
end)

assert(coroutine.status(co) == "suspended", "fresh coroutine should be suspended")
assert(coroutine.resume(co) == true, "resume should succeed")
assert(coroutine.status(co) == "suspended", "yielded coroutine should be suspended")

assert(coroutine.resume(co) == true, "second resume should succeed")
assert(coroutine.status(co) == "dead", "completed coroutine should be dead")

print("hooray")