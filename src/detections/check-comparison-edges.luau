-- check-comparison-edges.luau
-- Checks cross-type comparison behavior.

assert(1 < 2, "number comparison mismatch")
assert("a" < "b", "string comparison mismatch")
assert(1 == 1.0, "integer and float equality mismatch")
assert("10" < "9", "string comparison is lexicographic")

local ok, err = pcall(function() return 1 < "a" end)
assert(not ok and type(err) == "string", "cross-type comparison should fail")

print("hooray")