-- check-string-length-unicode-multibyte.luau
-- Checks # on multibyte strings.

assert(#"é" == 2, "accented string length mismatch")
assert(#"😀" == 4, "astral string length mismatch")

print("hooray")