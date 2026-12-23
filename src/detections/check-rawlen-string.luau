-- check-rawlen-string.luau
-- Checks rawlen on strings.

assert(rawlen("hello") == 5, "rawlen on string mismatch")
assert(rawlen("") == 0, "rawlen on empty string mismatch")

print("hooray")