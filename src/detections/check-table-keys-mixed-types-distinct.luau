-- check-table-keys-mixed-types-distinct.luau
-- Checks mixed table key types.

local t = {}
t[1] = "int"
t["1"] = "string"
assert(t[1] == "int" and t["1"] == "string", "mixed key types mismatch")

print("hooray")