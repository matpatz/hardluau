-- check-coroutine-running.luau
-- Checks coroutine.running identity behavior.

local mainThread = coroutine.running()
assert(type(mainThread) == "thread", "coroutine.running should return a thread")

local inner = coroutine.running()
assert(mainThread == inner, "coroutine.running should be stable on the main thread")

local child = coroutine.create(function()
    return coroutine.running()
end)
local ok, childThread = coroutine.resume(child)
assert(ok and childThread ~= mainThread, "coroutine.running should differ inside a new coroutine")

print("hooray")