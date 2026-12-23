-- weak-table-gc.luau
-- Weak tables with __mode "v" and "k". Garbage collection behavior with
-- weak references is hard to recover from bytecode alone.

local weakValues = setmetatable({}, { __mode = "v" })
local weakKeys = setmetatable({}, { __mode = "k" })

local temp = { data = "temporary" }
weakValues[temp] = "value"
weakKeys[temp] = "key"

assert(weakValues[temp] == "value", "weak value should be accessible")
assert(weakKeys[temp] == "key", "weak key should be accessible")

temp = nil
collectgarbage()

-- After GC, weak values may be collected (implementation-dependent).
-- The test just verifies the table structure is still valid.
local count = 0
for _ in pairs(weakValues) do
	count += 1
end
assert(count <= 1, "weak table should have at most 1 entry")