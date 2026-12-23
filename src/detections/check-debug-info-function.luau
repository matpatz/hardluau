-- check-debug-info-function.luau
-- Checks debug.info on functions.

local info = debug.info(print, "s")
assert(type(info) == "string", "debug.info on function source mismatch")

local name = debug.info(print, "n")
assert(type(name) == "string", "debug.info on function name mismatch")

print("hooray")