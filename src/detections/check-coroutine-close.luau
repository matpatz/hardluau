-- check-coroutine-close.luau
-- Tests coroutine close semantics on a suspended yield.

if type(coroutine.close) ~= "function" then
    print("no coroutine.close")
    return
end

local suspended = coroutine.create(function()
    coroutine.yield()
    error("close should prevent resumption")
end)

assert(coroutine.resume(suspended) == true, "initial coroutine resume failed")
local ok, closeError = coroutine.close(suspended)
assert(ok == true and closeError == nil, "coroutine.close did not close successfully")
assert(coroutine.status(suspended) == "dead", "closed coroutine is not dead")

print("hooray")
