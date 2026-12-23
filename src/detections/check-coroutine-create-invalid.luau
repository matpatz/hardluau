-- check-coroutine-create-invalid.luau
-- Checks coroutine.create with invalid arguments.

local ok, err = pcall(coroutine.create, 42)
assert(not ok and type(err) == "string", "coroutine.create with non-function should fail")

print("hooray")