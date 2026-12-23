-- check-math-fmod.luau
-- Checks math.fmod behavior.

assert(math.fmod(10, 3) == 1, "math.fmod basic mismatch")
assert(math.fmod(-10, 3) == -1, "math.fmod negative dividend mismatch")
assert(math.fmod(10, -3) == 1, "math.fmod negative divisor mismatch")

print("hooray")