-- opaque-predicate-guards.luau
-- Guards whose truth value is computed at runtime through metamethods and
-- float arithmetic, so a decompiler cannot fold them into constants.
-- Each branch is reachable; the "impossible" branches are only impossible
-- to a tool that assumes exact arithmetic.

local function opaque(n: number): boolean
	-- Metatable-driven comparison: `x < y` is not a plain opcode here.
	-- The proxy carries a numeric field so __lt receives numbers.
	local mt = {
		__lt = function(a, b)
			return (a + b) % 2 == 0
		end,
	}
	local proxy = setmetatable({ value = n }, mt)
	return proxy.value < n
end

local results: { number } = {}

for i = 1, 8 do
	-- Float noise makes the guard data-dependent, not constant.
	local noise = (i * 0.1 + 0.05) % 0.3
	local take = if opaque(i) then i * 2 else i * 2 + 1
	table.insert(results, take + noise)
end

-- The sum is deterministic even though every guard was opaque.
local total = 0
for _, v in results do
	total += v
end

assert(#results == 8, "expected 8 results")
assert(math.abs(total - 81.3) < 1e-9, "expected deterministic total, got " .. tostring(total))