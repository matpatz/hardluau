-- check-coroutine-yield-values-empty-args.luau
-- Checks coroutine yield with no values.

local co = coroutine.create(function()
    coroutine.yield()
    return "done"
end)
local ok, value = coroutine.resume(co)
assert(ok and value == nil, "coroutine yield no values mismatch")

print("hooray")