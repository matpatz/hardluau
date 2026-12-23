-- check-type-errors-thread-creation.luau
-- Checks type on threads.

assert(type(coroutine.create(function() end)) == "thread", "type thread mismatch")

print("hooray")