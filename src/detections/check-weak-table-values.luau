-- check-weak-table-values.luau
-- Checks weak value behavior.

local weak = setmetatable({}, {__mode = "v"})
local value = {}
weak.holder = value
assert(weak.holder == value, "weak value assignment mismatch")

value = nil
collectgarbage()
collectgarbage()
assert(weak.holder == nil, "weak value should be collectable")

print("hooray")