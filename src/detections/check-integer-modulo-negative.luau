-- check-integer-modulo-negative.luau
-- Checks integer modulo with negative operands.

assert((-10) % 3 == 2, "modulo negative dividend mismatch")
assert(10 % (-3) == -2, "modulo negative divisor mismatch")

print("hooray")