-- check-enum-semantics.luau
-- Checks Roblox Enum item identity and GetEnumItems stability.

if type(Enum) ~= "table" or type(game) ~= "userdata" then
    print("not Roblox Enum runtime")
    return
end

local item = Enum.UserInputType.MouseButton1
assert(item.EnumType == Enum.UserInputType, "Enum item EnumType mismatch")
assert(tostring(item) == "MouseButton1", "Enum item string mismatch")

local items = Enum.UserInputType:GetEnumItems()
assert(#items > 0, "GetEnumItems returned no items")
assert(items[#items].EnumType == Enum.UserInputType, "GetEnumItems returned foreign Enum types")

print("hooray")
