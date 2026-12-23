-- check-concat-separators.luau
-- Checks string concatenation edge behavior.

assert("a" .. "b" .. "c" == "abc", "chained concatenation mismatch")
assert("" .. "x" == "x", "empty prefix concatenation mismatch")
assert("x" .. "" == "x", "empty suffix concatenation mismatch")
assert(#("a" .. "b") == 2, "concatenation length mismatch")

print("hooray")