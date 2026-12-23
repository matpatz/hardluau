-- check-utf8-codes.luau
-- Checks utf8.codes iteration behavior.

local positions = {}
for position, code in utf8.codes("aÿ") do
    table.insert(positions, {position, code})
end
assert(#positions == 2, "utf8.codes count mismatch")
assert(positions[1][1] == 1 and positions[1][2] == 97, "utf8.codes first entry mismatch")
assert(positions[2][1] == 2 and positions[2][2] == 255, "utf8.codes second entry mismatch")

local ok, err = pcall(function()
    for _ in utf8.codes("\208") do end
end)
assert(not ok and type(err) == "string", "utf8.codes should reject invalid UTF-8")

print("hooray")