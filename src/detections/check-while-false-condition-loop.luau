-- check-while-false-condition-loop.luau
-- Checks while loops with false conditions.

local ran = false
while false do
    ran = true
end
assert(ran == false, "while false should not run")

print("hooray")