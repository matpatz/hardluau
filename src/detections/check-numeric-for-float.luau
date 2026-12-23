-- check-numeric-for-float.luau
-- Checks numeric for with float bounds.

local count = 0
for i = 0.5, 2.5, 0.5 do
    count += 1
end
assert(count == 5, "float-stepped loop count mismatch")

local ok, err = pcall(function()
    for i = 1, "x" do
    end
end)
assert(not ok and type(err) == "string", "string bound should fail")

print("hooray")