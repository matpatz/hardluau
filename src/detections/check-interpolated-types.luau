-- check-interpolated-types.luau
-- Checks interpolated string type coercion.

assert(`{true}` == "true", "interpolated boolean mismatch")
assert(`{1.5}` == "1.5", "interpolated float mismatch")
assert(`{nil}` == "nil", "interpolated nil mismatch")

print("hooray")