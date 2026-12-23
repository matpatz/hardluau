-- check-coroutine-create-args.luau
-- Checks coroutine.create argument passing.

local co = coroutine.create(function(a, b)
    return a + b
end)

local ok, result = coroutine.resume(co, 2, 3)
assert(ok and result == 5, "coroutine.create argument passing mismatch")

print("hooray")