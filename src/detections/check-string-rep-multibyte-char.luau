-- check-string-rep-multibyte-char.luau
-- Checks string.rep with multibyte characters.

assert(string.rep("é", 2) == "éé", "string.rep multibyte mismatch")

print("hooray")