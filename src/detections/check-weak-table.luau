-- check-weak-table.luau
-- Checks weak table key behavior.

local weak = setmetatable({}, {__mode = "k"})
local key = {}
weak[key] = "value"
assert(weak[key] == "value", "weak table assignment mismatch")

key = nil
collectgarbage()
collectgarbage()
assert(next(weak) == nil, "weak key should be collectable")

print("hooray")