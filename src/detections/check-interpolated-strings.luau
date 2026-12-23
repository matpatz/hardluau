-- check-interpolated-strings.luau
-- Checks interpolated string behavior.

local name = "world"
assert(`hello {name}` == "hello world", "interpolation mismatch")
assert(`{1 + 1}` == "2", "interpolated expression mismatch")
assert(`{name}-{name}` == "world-world", "repeated interpolation mismatch")

print("hooray")