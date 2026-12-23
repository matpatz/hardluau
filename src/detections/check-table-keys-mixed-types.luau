-- check-table-keys-mixed-types.luau
-- Checks mixed table key types.

local t = {}
t[1] = "int"
t["1"] = "string"
assert(t[1] == "int", "integer key mismatch")
assert(t["1"] == "string", "string key mismatch")

print("hooray")