-- check-string-char-single-byte.luau
-- Checks string.char with single byte.

assert(string.char(65) == "A", "string.char single byte mismatch")
assert(string.char(97) == "a", "string.char lowercase mismatch")

print("hooray")