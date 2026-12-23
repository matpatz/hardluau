-- check-debug-info-current.luau
-- Checks debug.info on the current frame.

local info = debug.info(0, "n")
assert(type(info) == "string", "debug.info current frame name mismatch")

local pastStack = debug.info(999, "s")
assert(pastStack == nil, "debug.info past the stack should be nil")

print("hooray")