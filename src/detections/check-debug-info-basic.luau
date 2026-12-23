-- check-debug-info-basic.luau
-- Checks debug.info basic frame metadata.

local info = debug.info(1, "s")
assert(type(info) == "string", "debug.info source should be a string")

local name = debug.info(1, "n")
assert(type(name) == "string", "debug.info name should be a string")

local line = debug.info(1, "l")
assert(type(line) == "number" and line > 0, "debug.info line should be positive")

local pastStack = debug.info(999, "s")
assert(pastStack == nil, "debug.info past the stack should be nil")

print("hooray")