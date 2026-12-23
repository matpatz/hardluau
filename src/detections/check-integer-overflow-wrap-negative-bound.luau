-- check-integer-overflow-wrap-negative-bound.luau
-- Checks integer underflow promotion.

assert(-2147483648 - 1 == -2147483649, "underflow promotion mismatch")

print("hooray")