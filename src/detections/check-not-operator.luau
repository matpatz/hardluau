-- check-not-operator.luau
-- Checks not operator behavior.

assert(not nil, "not nil should be true")
assert(not false, "not false should be true")
assert(not 0 == false, "not 0 should be false")
assert(not "" == false, "not empty string should be false")
assert(not not "x", "double negation mismatch")

print("hooray")