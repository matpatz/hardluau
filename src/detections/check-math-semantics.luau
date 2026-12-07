-- check-math-semantics.luau
-- Checks numeric clamp, sign, and result coercion behavior.

assert(math.clamp(-5, 0, 10) == 0, "math.clamp lower bound mismatch")
assert(math.clamp(15, 0, 10) == 10, "math.clamp upper bound mismatch")
assert(math.sign(-12) == -1, "negative math.sign mismatch")
assert(math.sign(0) == 0, "zero math.sign mismatch")
assert(math.sign(12) == 1, "positive math.sign mismatch")

print("hooray")
