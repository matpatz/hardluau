-- check-utf8-char-invalid.luau
-- Checks utf8.char invalid codepoint behavior.

local ok, err = pcall(utf8.char, -1)
assert(not ok and type(err) == "string", "utf8.char negative codepoint should fail")

local ok2, err2 = pcall(utf8.char, 0x110000)
assert(not ok2 and type(err2) == "string", "utf8.char oversized codepoint should fail")

print("hooray")