-- check-string-find-captures-empty-pattern.luau
-- Checks string.find with empty captures.

local start, stop = string.find("abc", "()(b)()")
assert(start == 2 and stop == 2, "string.find empty captures mismatch")

print("hooray")