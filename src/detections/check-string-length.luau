-- check-string-length.luau
-- Checks the # string length operator.

assert(#"hello" == 5, "string length mismatch")
assert(#"" == 0, "empty string length mismatch")
assert(#"é" == 2, "length counts bytes not characters")
assert(#("abc" .. "def") == 6, "concatenated length mismatch")

print("hooray")