-- check-select-semantics.luau
-- Verifies select indexing and trailing nil count semantics.

assert(select("#", "a", nil, "c") == 3, "select count mismatch")
assert(select(2, "a", nil, "c") == nil, "positive select indexing mismatch")
assert(select(-1, "a", nil, "c") == "c", "negative select indexing mismatch")

print("hooray")
