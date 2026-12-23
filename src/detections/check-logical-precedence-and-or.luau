-- check-logical-precedence-and-or.luau
-- Checks and/or precedence.

assert(false or true and false == false, "and binds tighter than or")
assert(true and false or true == true, "or fallback mismatch")

print("hooray")