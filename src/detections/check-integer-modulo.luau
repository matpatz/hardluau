-- check-integer-modulo.luau
-- Checks integer modulo operator behavior.

assert(10 % 3 == 1, "modulo basic mismatch")
assert((-10) % 3 == 2, "modulo negative dividend mismatch")
assert(10 % (-3) == -2, "modulo negative divisor mismatch")
assert(9 % 3 == 0, "modulo exact division mismatch")

print("hooray")