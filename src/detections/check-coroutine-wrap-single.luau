-- check-coroutine-wrap-single.luau
-- Checks coroutine.wrap with single yield.

local co = coroutine.wrap(function()
    coroutine.yield(42)
end)

assert(co() == 42, "coroutine.wrap single yield mismatch")
assert(co() == nil, "coroutine.wrap past end mismatch")

print("hooray")