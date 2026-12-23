-- if-expression-truthiness.luau
-- if-then-else expressions with falsy values in the then-branch.
-- The decompiler must preserve the expression semantics, not convert
-- to and/or which would give wrong results for false/nil.

local function test(cond: boolean, value: any, alt: any)
	return if cond then value else alt
end

-- false in then-branch should still return false
assert(test(true, false, "alt") == false, "false in then-branch should return false")
assert(test(true, nil, "alt") == nil, "nil in then-branch should return nil")

-- Chained elseif
local function classify(n: number): string
	if n < 0 then
		return "negative"
	elseif n == 0 then
		return "zero"
	else
		return "positive"
	end
end

assert(classify(-5) == "negative", "negative failed")
assert(classify(0) == "zero", "zero failed")
assert(classify(5) == "positive", "positive failed")

-- Expression in assignment
local x = if true then 10 else 20
assert(x == 10, "expression assignment failed")