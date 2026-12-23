-- check-number-literals.luau
-- Checks numeric literal forms.

assert(0x10 == 16, "hex literal mismatch")
assert(0b1010 == 10, "binary literal mismatch")
assert(1_000 == 1000, "underscore separator mismatch")
assert(1e2 == 100, "exponent literal mismatch")

print("hooray")