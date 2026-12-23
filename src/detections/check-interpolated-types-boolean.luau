-- check-interpolated-types-boolean.luau
-- Checks interpolated boolean values.

assert(`{true}` == "true", "interpolated boolean mismatch")
assert(`{false}` == "false", "interpolated false mismatch")

print("hooray")