-- check-vector3-semantics.luau
-- Tests Roblox Vector3 construction, arithmetic, magnitude, and typeof.

if type(typeof) ~= "function" or type(Vector3) ~= "table" then
    print("not Roblox data type runtime")
    return
end

local point = Vector3.new(3, 4, 12)
assert(typeof(point) == "Vector3", "typeof(Vector3) mismatch")
assert(point.Magnitude == 13, "Vector3 magnitude mismatch")
assert((point.Unit * point.Magnitude - point).Magnitude < 0.0001, "Vector3 unit mismatch")

print("hooray")
