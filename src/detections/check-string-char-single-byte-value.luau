-- check-string-char-single-byte-value.luau
-- Checks string.char with single byte value.

assert(string.char(65) == "A", "string.char single byte mismatch")

print("hooray")