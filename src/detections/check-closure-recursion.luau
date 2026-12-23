-- check-closure-recursion.luau
-- Checks recursive closures capturing upvalues.

local function makeRecursive()
    local calls = 0
    local function recursive(n)
        calls += 1
        if n <= 0 then
            return calls
        end
        return recursive(n - 1)
    end
    return recursive
end

local recursive = makeRecursive()
assert(recursive(3) == 4, "recursive closure mismatch")

print("hooray")