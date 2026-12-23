-- check-integer-division.luau
-- Checks integer division and modulo operators.

assert(7 // 2 == 3, "integer division mismatch")
assert(-7 // 2 == -4, "integer division floors toward negative infinity")
assert(7 % 2 == 1, "modulo mismatch")
assert(-7 % 2 == 1, "modulo of negative dividend mismatch")
assert(7 // 0.5 == 14, "integer division by float mismatch")

print("hooray")