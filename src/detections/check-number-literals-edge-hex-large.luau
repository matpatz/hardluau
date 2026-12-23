-- check-number-literals-edge-hex-large.luau
-- Checks large hex literals.

assert(0x7fffffff == 2147483647, "large hex literal mismatch")

print("hooray")