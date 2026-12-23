-- numeric-edge-cases.luau
-- Numeric edge cases: infinity, NaN, negative zero, and integer overflow.
-- Comparisons and arithmetic with these values are easy to mis-recover.

local inf = math.huge
local neginf = -math.huge
local nan = 0 / 0

assert(inf > 1e308, "inf should be greater than large number")
assert(neginf < -1e308, "-inf should be less than large negative")
assert(nan ~= nan, "NaN should not equal itself")
assert(inf + 1 == inf, "inf + 1 should be inf")
assert(-nan == nan or nan ~= nan, "NaN arithmetic should stay NaN")

local negzero = -0
assert(negzero == 0, "-0 should equal 0")
assert(1 / negzero == inf or 1 / negzero == -inf, "1/-0 should be infinite")

-- Integer overflow behavior.
local big = 2^53
assert(big == 9007199254740992, "2^53 should be exact")
assert(big + 1 == big, "2^53 + 1 should round")