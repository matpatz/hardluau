-- check-logical-precedence-and-or-binding.luau
-- Checks and/or precedence.

assert(false or true and false == false, "and binds tighter than or")

print("hooray")