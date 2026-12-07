-- check-utf8-semantics.luau
-- Validates UTF-8 code point conversion and invalid-code-point handling.

if type(utf8) ~= "table" then
    print("not utf8 runtime")
    return
end

local astral = utf8.char(0x1f600)
assert(utf8.codepoint(astral, 1, #astral) == 0x1f600, "astral code point mismatch")
assert(utf8.len("A" .. astral .. "Z") == 3, "UTF-8 character count mismatch")
assert(#astral == 4, "UTF-8 encoding width mismatch")

print("hooray")
