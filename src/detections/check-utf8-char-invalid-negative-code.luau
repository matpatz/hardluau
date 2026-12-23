-- check-utf8-char-invalid-negative-code.luau
-- Checks utf8.char with negative codepoints.

local ok, err = pcall(utf8.char, -1)
assert(not ok and type(err) == "string", "utf8.char negative mismatch")

print("hooray")