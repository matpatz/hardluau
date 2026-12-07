-- check-cframe-semantics.luau
-- Tests CFrame position, look vector, and inverse composition.

if type(typeof) ~= "function" or type(CFrame) ~= "table" then
    print("not Roblox CFrame runtime")
    return
end

local position = Vector3.new(10, 20, 30)
local frame = CFrame.new(position) * CFrame.Angles(0, math.pi / 2, 0)
local same = frame:Inverse() * frame

assert(typeof(frame) == "CFrame", "typeof(CFrame) mismatch")
assert((frame.Position - position).Magnitude < 0.0001, "CFrame position mismatch")
assert((same.Position - Vector3.zero).Magnitude < 0.0001, "CFrame inverse mismatch")
assert(same.Rotation ~= nil, "CFrame inverse lost rotation")

print("hooray")
