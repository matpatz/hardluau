-- check-table-freeze.luau
-- Checks table.freeze and table.isfrozen lifecycle behavior.

local mutable = {1, 2, 3}
assert(table.isfrozen(mutable) == false, "fresh table should not be frozen")

assert(table.freeze(mutable) == mutable, "table.freeze should return the same table")
assert(table.isfrozen(mutable) == true, "frozen table should report frozen")

local ok, err = pcall(table.freeze, mutable)
assert(not ok and type(err) == "string" and err:find("already frozen", 1, true) ~= nil, "double freeze error mismatch")

print("hooray")