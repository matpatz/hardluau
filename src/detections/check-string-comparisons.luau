-- check-string-comparisons.luau
-- Checks string comparison behavior.

assert("abc" == "abc", "identical strings mismatch")
assert("abc" < "abd", "lexicographic ordering mismatch")
assert("Z" < "a", "case ordering mismatch")
assert("" < "a", "empty string ordering mismatch")

print("hooray")