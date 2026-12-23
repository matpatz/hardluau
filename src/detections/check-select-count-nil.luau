-- check-select-count-nil.luau
-- Checks select "#" with nil arguments.

assert(select("#", 1, nil, 3) == 3, "select count with nil mismatch")
assert(select("#", nil, nil) == 2, "select count of nils mismatch")

local ok, value = pcall(select, 2, "a", nil)
assert(ok and value == nil, "select should return nil values")

print("hooray")