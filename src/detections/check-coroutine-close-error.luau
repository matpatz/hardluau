-- check-coroutine-close-error.luau
-- Checks coroutine.close error behavior.

if type(coroutine.close) ~= "function" then
    print("no coroutine.close")
    return
end

local co = coroutine.create(function()
    coroutine.yield()
end)

assert(coroutine.resume(co) == true, "setup resume failed")
local ok, err = coroutine.close(co)
assert(ok == true, "close should succeed")
assert(err == nil, "close error should be nil")

print("hooray")