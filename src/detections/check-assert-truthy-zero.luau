-- check-assert-truthy-zero.luau
-- Checks assert with zero.

assert(assert(0) == 0, "assert zero mismatch")
assert(assert("") == "", "assert empty string mismatch")

print("hooray")