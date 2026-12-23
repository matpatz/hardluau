-- check-coroutine-close-error-nil.luau
-- Checks coroutine.close error is nil.

if type(coroutine.close) ~= "function" then
    print("no coroutine.close")
    return
end

local co = coroutine.create(function() coroutine.yield() end)
coroutine.resume(co)
local ok, err = coroutine.close(co)
assert(ok == true and err == nil, "coroutine.close error should be nil")

print("hooray")