-- check-color3-semantics.luau
-- Tests Color3 RGB conversion and hexadecimal formatting.

if type(Color3) ~= "table" or type(typeof) ~= "function" then
    print("not Roblox Color3 runtime")
    return
end

local color = Color3.fromRGB(255, 128, 0)
assert(typeof(color) == "Color3", "typeof(Color3) mismatch")
assert(color.R == 1, "Color3 red conversion mismatch")
assert(math.abs(color.G - 128 / 255) < 0.0001, "Color3 green conversion mismatch")
assert(color.B == 0, "Color3 blue conversion mismatch")

if type(color.ToHex) == "function" then
    assert(color:ToHex() == "ff8000", "Color3.ToHex mismatch")
end

print("hooray")
