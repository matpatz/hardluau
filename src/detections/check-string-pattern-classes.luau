-- check-string-pattern-classes.luau
-- Checks Lua pattern character classes.

assert(string.match("abc123", "%d+") == "123", "digit class mismatch")
assert(string.match("abc", "%a+") == "abc", "alpha class mismatch")
assert(string.match("abc", "[bc]c") == "bc", "set class mismatch")

print("hooray")