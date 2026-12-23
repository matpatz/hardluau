-- check-select-negative-past-start-index.luau
-- Checks select with negative index past start.

local ok, err = pcall(select, -4, "a", "b")
assert(not ok and type(err) == "string", "select past start should fail")

print("hooray")