-- check-utf8-encode.luau
-- Checks utf8.char and utf8.codepoint behavior.

assert(utf8.char(233) == "é", "utf8.char latin-1 mismatch")
assert(utf8.char(0x1F600) == "😀", "utf8.char astral mismatch")
assert(utf8.codepoint("é") == 233, "utf8.codepoint latin-1 mismatch")
assert(utf8.codepoint("😀") == 0x1F600, "utf8.codepoint astral mismatch")

print("hooray")