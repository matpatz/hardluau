-- check-rawequal-interning.luau
-- Checks rawequal identity versus equality behavior.

local shared = {}
assert(rawequal(shared, shared) == true, "same table should be rawequal")
assert(rawequal({}, {}) == false, "distinct tables should not be rawequal")

local first = string.rep("x", 100)
local second = string.rep("x", 100)
assert(first == second, "equal long strings should compare equal")
assert(rawequal(first, second) == true, "equal long strings should be rawequal")

print("hooray")