-- check-integer-overflow-wrap.luau
-- Checks integer boundary promotion to floats.

local intMax = 2 ^ 31 - 1
assert(intMax + 1 == 2147483648, "overflow promotion mismatch")
assert(-2147483648 - 1 == -2147483649, "underflow promotion mismatch")
assert(intMax * 2 == 4294967294, "multiplication promotion mismatch")

print("hooray")