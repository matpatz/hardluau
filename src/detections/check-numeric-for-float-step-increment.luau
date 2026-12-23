-- check-numeric-for-float-step-increment.luau
-- Checks numeric for with float step.

local count = 0
for i = 0, 1, 0.25 do
    count += 1
end
assert(count == 5, "float step count mismatch")

print("hooray")