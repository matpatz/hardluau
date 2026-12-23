-- check-table-keys-mixed.luau
-- Checks mixed table key types.

local t = {}
t[1] = "int"
t["1"] = "string"
t[1.0] = "float"
assert(t[1] == "float", "float key should overwrite integer key")
assert(t["1"] == "string", "string key should be distinct")

print("hooray")