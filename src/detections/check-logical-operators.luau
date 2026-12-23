-- check-logical-operators.luau
-- Checks and/or short-circuit and return values.

assert(1 and 2 == 2, "and should return the right operand")
assert(nil or "default" == "default", "or should return the right operand on nil")
assert((false and "never") == false, "and should short-circuit")
assert(("value" or "never") == "value", "or should short-circuit")