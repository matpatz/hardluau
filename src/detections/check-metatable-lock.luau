-- check-metatable-lock.luau
-- Tests __metatable protection and whether raw operations bypass it.

local tableValue = {}
local protected = setmetatable(tableValue, {
    __metatable = "locked",
    __index = function()
        return "through-metamethod"
    end,
})

assert(getmetatable(protected) == "locked", "protected metatable was exposed")
assert(protected.missing == "through-metamethod", "index metamethod did not run")
assert(rawget(protected, "missing") == nil, "rawget bypassed expected nil value")

local replacementOk = pcall(setmetatable, protected, {})
assert(replacementOk == false, "protected metatable was replaceable")

print("hooray")
