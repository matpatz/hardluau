-- check-function-multiple-returns.luau
-- Checks multiple return truncation behavior.

local function two()
    return 1, 2
end

local a = two()
assert(a == 1, "single assignment should take the first value")

local b, c = two()
assert(b == 1 and c == 2, "full assignment mismatch")

local d, e = two(), 3
assert(d == 1 and e == 3, "truncation in expression list mismatch")

print("hooray")