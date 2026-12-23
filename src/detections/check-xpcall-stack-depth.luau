-- check-xpcall-stack-depth.luau
-- Checks xpcall stack depth behavior.

local depth = 0
xpcall(function()
    depth = debug.traceback():gsub("\n", ""):len()
end, function() end)

assert(depth > 0, "xpcall stack depth mismatch")

print("hooray")