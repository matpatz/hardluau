-- check-if-expression-nested.luau
-- Checks nested if-expressions.

local result = if if true then 1 else 2 == 1 then "outer-true" else "outer-false"
assert(result == "outer-true", "nested if-expression mismatch")

local fallback = if nil then "a" else if false then "b" else "c"
assert(fallback == "c", "chained if-expression fallback mismatch")

print("hooray")