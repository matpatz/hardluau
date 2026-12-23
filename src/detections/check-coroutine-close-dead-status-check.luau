-- check-coroutine-close-dead-status-check.luau
-- Checks coroutine.close on already dead coroutines.

if type(coroutine.close) ~= "function" then
    print("no coroutine.close")
    return
end

local co = coroutine.create(function() end)
coroutine.resume(co)
local ok, err = coroutine.close(co)
assert(ok == true and err == nil, "close dead coroutine mismatch")

print("hooray")