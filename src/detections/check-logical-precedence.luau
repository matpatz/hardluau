-- check-logical-precedence.luau
-- Checks and/or precedence behavior.

assert(false or true and false == false, "and should bind tighter than or")
assert(true and false or true == true, "or fallback mismatch")
assert(nil and nil or "default" == "default", "nil chain mismatch")

print("hooray")