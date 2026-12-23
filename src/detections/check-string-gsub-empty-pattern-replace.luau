-- check-string-gsub-empty-pattern-replace.luau
-- Checks string.gsub with empty patterns.

local result, count = string.gsub("abc", "", "-")
assert(result == "-a-b-c-" and count == 4, "string.gsub empty pattern mismatch")

print("hooray")