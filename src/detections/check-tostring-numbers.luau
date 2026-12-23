-- check-tostring-numbers.luau
-- Checks tostring behavior for numbers and other values.

assert(tostring(1) == "1", "tostring integer mismatch")
assert(tostring(1.5) == "1.5", "tostring float mismatch")
assert(tostring(-0) == "-0", "tostring negative zero mismatch")
assert(tostring(true) == "true", "tostring boolean mismatch")
assert(tostring(nil) == "nil", "tostring nil mismatch")

print("hooray")