-- math-library-edge-cases.luau
-- Math library functions with edge cases: math.floor, math.ceil, math.fmod,
-- math.max, math.min with multiple arguments. The behavior at boundaries
-- is easy to mis-recover.

assert(math.floor(3.7) == 3, "floor failed")
assert(math.floor(-3.7) == -4, "floor negative failed")
assert(math.ceil(3.2) == 4, "ceil failed")
assert(math.ceil(-3.2) == -3, "ceil negative failed")

assert(math.fmod(10, 3) == 1, "fmod failed")
assert(math.fmod(-10, 3) == -1, "fmod negative failed")

assert(math.max(1, 2, 3) == 3, "max failed")
assert(math.min(1, 2, 3) == 1, "min failed")
assert(math.max(-1, -2) == -1, "max negative failed")

assert(math.abs(-5) == 5, "abs failed")
assert(math.abs(5) == 5, "abs positive failed")