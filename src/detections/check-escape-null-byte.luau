-- check-escape-null-byte.luau
-- Checks null byte escapes.

assert("\0" == string.char(0), "null escape mismatch")
assert(#"\0" == 1, "null byte length mismatch")

print("hooray")