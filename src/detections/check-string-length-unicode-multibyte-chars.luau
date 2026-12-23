-- check-string-length-unicode-multibyte-chars.luau
-- Checks # on multibyte strings.

assert(#"é" == 2, "accented string length mismatch")

print("hooray")