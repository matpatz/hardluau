-- check-varargs-select.luau
-- Checks select over forwarded varargs.

local function passthrough(...)
    return select("#", ...)
end

assert(passthrough() == 0, "empty passthrough count mismatch")
assert(passthrough(1, 2, 3) == 3, "passthrough count mismatch")
assert(passthrough(nil, nil) == 2, "nil passthrough count mismatch")

print("hooray")