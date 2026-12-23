-- check-math-random-bounds.luau
-- Checks bounded math.random behavior.

math.randomseed(99)
for _ = 1, 50 do
    local value = math.random(10, 20)
    assert(value >= 10 and value <= 20, "bounded math.random out of range")
end

assert(math.random(7, 7) == 7, "degenerate range mismatch")

print("hooray")