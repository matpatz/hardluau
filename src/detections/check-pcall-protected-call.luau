-- check-pcall-protected-call.luau
-- Checks pcall with multiple arguments.

local ok, a, b = pcall(function(x, y)
    return x + y
end, 1, 2)
assert(ok and a == 3, "pcall argument passing mismatch")

local ok2, err = pcall(function(x)
    return x.field
end, nil)
assert(not ok2 and type(err) == "string", "pcall error propagation mismatch")

print("hooray")