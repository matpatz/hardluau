-- check-string-char-boundary-max.luau
-- Checks string.char at maximum byte value.

assert(string.char(255) == "\255", "string.char max byte mismatch")

print("hooray")