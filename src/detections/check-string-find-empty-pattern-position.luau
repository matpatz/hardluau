-- check-string-find-empty-pattern-position.luau
-- Checks string.find with empty patterns.

local start, stop = string.find("abc", "")
assert(start == 1 and stop == 0, "string.find empty pattern mismatch")

print("hooray")