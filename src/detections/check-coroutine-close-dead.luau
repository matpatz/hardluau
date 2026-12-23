-- check-coroutine-close-dead.luau
-- Checks coroutine.close on a dead coroutine.

if type(coroutine.close) ~= "function" then
    print("no coroutine.close")
    return
end

local co = coroutine.create(function() end)
coroutine.resume(co)
assert(coroutine.status(co) == "dead", "setup: coroutine should be dead")

local ok, err = coroutine.close(co)
assert(ok == true and err == nil, "closing a dead coroutine should succeed")

print("hooray")