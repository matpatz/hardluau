-- check-integer-overflow.luau
-- Checks integer boundary behavior.

local intMax = 2 ^ 31 - 1
assert(intMax + 1 == 2147483648, "integer overflow should promote to float")
assert(-intMax - 2 == -2147483649, "integer underflow should promote to float")
assert(intMax // 1 == intMax, "integer division by one mismatch")

print("hooray")