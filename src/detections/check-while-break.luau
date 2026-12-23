-- check-while-break.luau
-- Checks while loop and break behavior.

local count = 0
while true do
    count += 1
    if count >= 5 then
        break
    end
end
assert(count == 5, "while-break count mismatch")

local skipped = 0
while skipped < 3 do
    skipped += 1
    if skipped == 2 then
        continue
    end
end
assert(skipped == 3, "continue mismatch")

print("hooray")