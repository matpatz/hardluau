-- check-debug-info.luau
-- Verifies debug.info frame metadata return types.

local source, line, name = debug.info(1, "sln")
assert(type(source) == "string", "debug.info source should be a string")
assert(type(line) == "number" and line > 0, "debug.info line should be positive")
assert(type(name) == "string", "debug.info name should be a string")

print("hooray")