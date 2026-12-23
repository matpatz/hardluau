-- recursive-fibonacci.luau
-- Recursive function with multiple base cases and deep recursion. The
-- call stack shape is easy to mis-recover in decompiled output.

local function fib(n: number): number
	if n <= 1 then
		return n
	end
	return fib(n - 1) + fib(n - 2)
end

assert(fib(0) == 0, "fib(0) failed")
assert(fib(1) == 1, "fib(1) failed")
assert(fib(2) == 1, "fib(2) failed")
assert(fib(10) == 55, "fib(10) failed")

-- Mutual recursion.
local isOdd
local function isEven(n: number): boolean
	if n == 0 then
		return true
	end
	return isOdd(n - 1)
end

isOdd = function(n: number): boolean
	if n == 0 then
		return false
	end
	return isEven(n - 1)
end

assert(isEven(4), "4 should be even")
assert(isOdd(5), "5 should be odd")