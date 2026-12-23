-- check-unpack-range.luau
-- Checks table.unpack with explicit range arguments.

local first, second = table.unpack({10, 20, 30}, 2, 3)
assert(first == 20 and second == 30, "table.unpack range mismatch")

local a, b = table.unpack({1, 2, 3}, 1, 2)
assert(a == 1 and b == 2, "table.unpack partial range mismatch")

print("hooray")