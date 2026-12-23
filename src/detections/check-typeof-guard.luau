-- check-typeof-guard.luau
-- Checks typeof on builtin values.

assert(typeof(1) == "number", "typeof number mismatch")
assert(typeof("s") == "string", "typeof string mismatch")
assert(typeof(true) == "boolean", "typeof boolean mismatch")
assert(typeof(print) == "function", "typeof function mismatch")
assert(typeof({}) == "table", "typeof table mismatch")
assert(typeof(nil) == "nil", "typeof nil mismatch")

print("hooray")