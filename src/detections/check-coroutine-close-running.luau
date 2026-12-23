-- check-coroutine-close-running.luau
-- Checks coroutine.close on a running coroutine.

if type(coroutine.close) ~= "function" then
    print("no coroutine.close")
    return
end

local co = coroutine.create(function()
    coroutine.yield()
end)

assert(coroutine.resume(co) == true, "setup resume failed")
local ok, err = coroutine.close(co)
assert(ok == true and err == nil, "close of suspended coroutine mismatch")
assert(coroutine.status(co) == "dead", "closed coroutine should be dead")

print("hooray")