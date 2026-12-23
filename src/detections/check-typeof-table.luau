-- check-typeof-table.luau
-- Checks typeof on tables versus type.

assert(typeof({}) == "table", "typeof table mismatch")
assert(type({}) == "table", "type table mismatch")

local frozen = table.freeze({1})
assert(typeof(frozen) == "table", "typeof frozen table mismatch")

print("hooray")