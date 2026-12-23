-- check-coroutine-wrap.luau
-- Checks coroutine.wrap yield/resume pairing.

local co = coroutine.wrap(function()
    coroutine.yield(1)
    coroutine.yield(2)
    return 3
end)

assert(co() == 1, "coroutine.wrap first yield mismatch")
assert(co() == 2, "coroutine.wrap second yield mismatch")
assert(co() == 3, "coroutine.wrap return mismatch")

local ok = pcall(co)
assert(not ok, "coroutine.wrap past the end should error")