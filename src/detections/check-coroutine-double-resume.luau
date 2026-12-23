-- check-coroutine-double-resume.luau
-- Checks resuming a running coroutine.

local co = coroutine.create(function()
    coroutine.yield()
    coroutine.yield()
end)

assert(coroutine.resume(co) == true, "first resume mismatch")
local ok = coroutine.resume(co)
assert(ok == true, "second resume should succeed")
assert(coroutine.status(co) == "suspended", "coroutine should still be suspended")

print("hooray")