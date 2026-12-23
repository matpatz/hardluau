-- check-assert-truthy-zero-value.luau
-- Checks assert with zero.

assert(assert(0) == 0, "assert zero mismatch")

print("hooray")