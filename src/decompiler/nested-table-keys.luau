-- nested-table-keys.luau
-- Tables with mixed key types (string, number, boolean-as-value) and
-- nested tables used as keys via __eq. Decompilers that assume string
-- keys mis-recover the table structure.

local t = {}
t[1] = "one"
t["two"] = 2
t[3.5] = "float key"

local nested = {}
nested[t] = "table as key"

assert(t[1] == "one", "numeric key failed")
assert(t.two == 2, "string key failed")
assert(t[3.5] == "float key", "float key failed")
assert(nested[t] == "table as key", "table key failed")

-- Iteration order should cover all keys.
local count = 0
for _ in pairs(t) do
	count += 1
end
assert(count == 3, "expected 3 keys, got " .. count)