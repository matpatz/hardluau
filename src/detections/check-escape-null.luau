-- check-escape-null.luau
-- Checks null byte escapes.

assert("\0" == string.char(0), "null escape mismatch")
assert(#"\0" == 1, "null byte length mismatch")
assert("\0a\0" == string.char(0) .. "a" .. string.char(0), "embedded null mismatch")

print("hooray")