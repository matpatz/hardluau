-- check-function-arity-extra.luau
-- Checks function calls with extra arguments.

local function single(a) return a end
assert(single(1, 2, 3) == 1, "extra arguments should be ignored")

print("hooray")