-- check-string-comparisons-case.luau
-- Checks string case comparisons.

assert("Z" < "a", "uppercase before lowercase mismatch")
assert("A" < "B", "uppercase ordering mismatch")

print("hooray")