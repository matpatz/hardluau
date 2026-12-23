-- check-escape-null-byte-character.luau
-- Checks null byte escapes.

assert("\0" == string.char(0), "null escape mismatch")

print("hooray")