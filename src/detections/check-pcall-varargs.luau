-- check-pcall-varargs.luau
-- Tests pcall return shape for success, failure, and vararg forwarding.

local function pack(...)
    return select("#", ...), ...
end

local ok, count, first, second, third = pcall(pack, "a", nil, "c")
assert(ok and count == 3, "pcall failed to preserve vararg count")
assert(first == "a" and second == nil and third == "c", "pcall lost trailing varargs")

local ok2 = pcall(function()
    error("probe")
end)
assert(ok2 == false, "pcall success shape changed")

print("hooray")
