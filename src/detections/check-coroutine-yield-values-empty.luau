-- check-coroutine-yield-values-empty.luau
-- Checks coroutine yield with no values.

local co = coroutine.create(function()
    coroutine.yield()
    return "done"
end)

local ok, value = coroutine.resume(co)
assert(ok and value == nil, "coroutine yield no values mismatch")

local ok2 = coroutine.resume(co)
assert(ok2 == true, "second resume should succeed")

print("hooray")