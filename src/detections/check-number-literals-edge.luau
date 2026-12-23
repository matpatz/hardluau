-- check-number-literals-edge.luau
-- Checks numeric literal edge forms.

assert(0x7fffffff == 2147483647, "large hex literal mismatch")
assert(0b11111111 == 255, "large binary literal mismatch")
assert(1_000_000 == 1e6, "underscored literal mismatch")

print("hooray")