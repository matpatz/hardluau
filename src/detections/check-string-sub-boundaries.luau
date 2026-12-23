-- check-string-sub-boundaries.luau
-- Checks string.sub boundary behavior.

assert(string.sub("abc", 1, 3) == "abc", "string.sub full range mismatch")
assert(string.sub("abc", 2, 2) == "b", "string.sub single character mismatch")
assert(string.sub("abc", 4, 5) == "", "string.sub past end mismatch")

print("hooray")