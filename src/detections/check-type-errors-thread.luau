-- check-type-errors-thread.luau
-- Checks type on threads.

assert(type(coroutine.create(function() end)) == "thread", "type thread mismatch")

print("hooray")