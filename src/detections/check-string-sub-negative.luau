-- check-string-sub-negative.luau
-- Checks string.sub negative index behavior.

assert(string.sub("hello", -5) == "hello", "string.sub full negative range mismatch")
assert(string.sub("hello", -3) == "llo", "string.sub negative start mismatch")
assert(string.sub("hello", 2, -2) == "ell", "string.sub mixed indices mismatch")
assert(string.sub("hello", 6) == "", "string.sub past the end should be empty")

print("hooray")