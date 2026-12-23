-- check-coroutine-running-main-thread.luau
-- Checks coroutine.running on the main thread.

local main = coroutine.running()
assert(type(main) == "thread", "coroutine.running should return a thread")

print("hooray")