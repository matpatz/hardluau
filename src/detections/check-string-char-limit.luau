-- check-string-char-limit.luau
-- Checks string.char codepoint boundaries.

local ok, byte = pcall(string.char, 255)
assert(ok and byte == "\255", "string.char at the codepoint limit mismatch")

local ok2, err = pcall(string.char, 256)
assert(not ok2 and type(err) == "string" and err:find("invalid value", 1, true) ~= nil, "string.char past the limit should fail")

assert(string.char(65, 66) == "AB", "string.char multi-argument mismatch")

print("hooray")