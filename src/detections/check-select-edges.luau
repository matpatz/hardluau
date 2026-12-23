-- check-select-edges.luau
-- Checks select edge cases beyond basic indexing.

assert(select("#") == 0, "select count of no arguments mismatch")
assert(select("#", nil) == 1, "select count should include nil")
assert(select(1, "only") == "only", "select first argument mismatch")

local ok, err = pcall(select, 0, "a")
assert(not ok and type(err) == "string", "select index zero should fail")

print("hooray")