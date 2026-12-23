-- check-string-rep-multibyte.luau
-- Checks string.rep with multibyte characters.

assert(string.rep("é", 2) == "éé", "string.rep multibyte mismatch")
assert(#string.rep("x", 10) == 10, "string.rep length mismatch")

print("hooray")