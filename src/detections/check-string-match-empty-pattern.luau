-- check-string-match-empty-pattern.luau
-- Checks string.match with empty patterns.

assert(string.match("abc", "") == "", "string.match empty pattern mismatch")

print("hooray")