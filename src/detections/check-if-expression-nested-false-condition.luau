-- check-if-expression-nested-false-condition.luau
-- Checks nested if-expressions with false conditions.

local result = if if false then 1 else 2 == 2 then "outer" else "inner"
assert(result == "outer", "nested if-expression false mismatch")

print("hooray")