-- check-type-errors.luau
-- Checks type() on unusual values.

assert(type(math.huge) == "number", "type of huge mismatch")
assert(type(-0) == "number", "type of negative zero mismatch")
assert(type(coroutine.create(function() end)) == "thread", "type of thread mismatch")

print("hooray")