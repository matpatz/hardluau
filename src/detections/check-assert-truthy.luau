-- check-assert-truthy.luau
-- Checks assert with truthy values.

assert(assert(1) == 1, "assert should return truthy values")
assert(assert("text") == "text", "assert string mismatch")
assert(assert(0) == 0, "assert zero mismatch")

print("hooray")