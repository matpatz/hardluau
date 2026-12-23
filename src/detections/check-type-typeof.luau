-- check-type-typeof.luau
-- Checks type and typeof distinctions.

assert(type({}) == "table", "type of table mismatch")
assert(type(print) == "function", "type of function mismatch")
assert(type("s") == "string", "type of string mismatch")
assert(type(1) == "number", "type of number mismatch")
assert(type(true) == "boolean", "type of boolean mismatch")
assert(type(nil) == "nil", "type of nil mismatch")
assert(typeof({}) == "table", "typeof of table mismatch")

print("hooray")