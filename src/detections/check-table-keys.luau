-- check-table-keys.luau
-- Checks table key behavior.

local mixed = {[1] = "one", ["two"] = 2, [true] = "yes"}
assert(mixed[1] == "one", "integer key mismatch")
assert(mixed["two"] == 2, "string key mismatch")
assert(mixed[true] == "yes", "boolean key mismatch")
assert(mixed[1.0] == "one", "float key should equal integer key")

print("hooray")