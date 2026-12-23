-- check-string-char-boundary.luau
-- Checks string.char boundary values.

assert(string.char(0) == "\0", "string.char zero mismatch")
assert(string.char(255) == "\255", "string.char max mismatch")

local ok, err = pcall(string.char, 256)
assert(not ok and type(err) == "string", "string.char past max should fail")

print("hooray")