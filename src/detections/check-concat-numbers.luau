-- check-concat-numbers.luau
-- Checks concatenation with numbers.

assert("v" .. 1 == "v1", "concatenation with integer mismatch")
assert(1 .. 2 == "12", "integer concatenation mismatch")
assert("x" .. 1.5 == "x1.5", "concatenation with float mismatch")

print("hooray")