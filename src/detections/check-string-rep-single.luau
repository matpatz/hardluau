-- check-string-rep-single.luau
-- Checks string.rep with single repetitions.

assert(string.rep("a", 1) == "a", "string.rep single mismatch")
assert(string.rep("ab", 0) == "", "string.rep zero mismatch")
assert(string.rep("", 5) == "", "string.rep empty string mismatch")

print("hooray")