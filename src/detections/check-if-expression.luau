-- check-if-expression.luau
-- Checks if-expression truthiness rules.

assert(if 1 then "yes" else "no" == "yes", "if-expression truthy mismatch")
assert(if nil then "yes" else "no" == "no", "if-expression nil mismatch")
assert(if false then "yes" else "no" == "no", "if-expression false mismatch")
assert(if 0 then "yes" else "no" == "yes", "if-expression zero is truthy")

print("hooray")