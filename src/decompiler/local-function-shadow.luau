-- local-function-shadow.luau
-- A local number binding later reassigned to a function, then called.
-- The decompiler must track that the same name changes type and that
-- the function body captures the final binding.

local v = 0
v = function()
	return v
end

-- v is now a function; calling it returns the function itself.
local result = v()
assert(type(result) == "function", "v() should return the function")
assert(result == v, "returned value should be v itself")

-- Reassign back to a number.
v = 42
assert(v == 42, "v should be 42 after reassignment")