-- check-debug-info-flags.luau
-- Checks debug.info combined flag output.

local source, line, name, paramCount, isVariadic = debug.info(1, "slnaf")
assert(type(source) == "string", "debug.info source mismatch")
assert(type(line) == "number", "debug.info line mismatch")
assert(type(name) == "string", "debug.info name mismatch")
assert(type(paramCount) == "number", "debug.info param count mismatch")
assert(type(isVariadic) == "boolean", "debug.info variadic mismatch")

print("hooray")