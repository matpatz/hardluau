-- check-select-negative.luau
-- Checks negative select indexing.

assert(select(-1, "a", "b", "c") == "c", "select -1 mismatch")
assert(select(-2, "a", "b", "c") == "b", "select -2 mismatch")
assert(select(-3, "a", "b", "c") == "a", "select -3 mismatch")

local ok, err = pcall(select, -4, "a")
assert(not ok and type(err) == "string", "select past the start should fail")

print("hooray")