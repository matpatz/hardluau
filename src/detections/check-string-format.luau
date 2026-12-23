-- check-string-format.luau
-- Checks string.format specifier behavior.

assert(string.format("%d", 42) == "42", "string.format integer mismatch")
assert(string.format("%5.2f", 3.14159) == " 3.14", "string.format float padding mismatch")
assert(string.format("%s-%s", "a", "b") == "a-b", "string.format string mismatch")
assert(string.format("%x", 255) == "ff", "string.format hex mismatch")
assert(string.format("%q", "hi") == "\"hi\"", "string.format quoted mismatch")

print("hooray")