-- check-assert-truthy-values.luau
-- Checks assert with truthy values.

assert(assert(1) == 1, "assert should return truthy values")
assert(assert("text") == "text", "assert string mismatch")

print("hooray")