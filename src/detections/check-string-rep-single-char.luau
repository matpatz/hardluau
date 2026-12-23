-- check-string-rep-single-char.luau
-- Checks string.rep with single character.

assert(string.rep("a", 1) == "a", "string.rep single char mismatch")
assert(string.rep("a", 0) == "", "string.rep zero mismatch")

print("hooray")