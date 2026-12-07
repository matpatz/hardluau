-- check-loadstring.luau
-- Executes a minimal loadstring probe and validates the returned varargs.

if type(loadstring) ~= "function" then
    print("no loadstring")
    return
end

local function1 = loadstring("return 6 * 7")
assert(function1 ~= nil, "loadstring did not compile valid code")
assert(function1() == 42, "loadstring function produced wrong result")

local function2, loadError = loadstring("return =")
assert(function2 == nil and type(loadError) == "string", "loadstring did not reject invalid syntax")

print("hooray")
