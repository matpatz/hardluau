-- typed-variadic-annotation.luau
-- Typed variadic parameters (...: T). The decompiler must preserve the
-- type annotation and the variadic semantics.

local function sum(...: number): number
	local total = 0
	for i = 1, select("#", ...) do
		total += select(i, ...)
	end
	return total
end

assert(sum(1, 2, 3) == 6, "sum(1,2,3) should be 6")
assert(sum() == 0, "sum() should be 0")
assert(sum(10, 20, 30, 40) == 100, "sum of 4 should be 100")

-- Variadic with mixed types (untyped)
local function count(...): number
	return select("#", ...)
end

assert(count(1, "two", true, nil) == 4, "count should be 4")
assert(count() == 0, "count() should be 0")