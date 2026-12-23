-- check-string-length-unicode.luau
-- Checks # on multibyte strings.

assert(#"é" == 2, "accented string length mismatch")
assert(#"😀" == 4, "astral string length mismatch")
assert(#("abc" .. "é") == 5, "concatenated multibyte length mismatch")

print("hooray")