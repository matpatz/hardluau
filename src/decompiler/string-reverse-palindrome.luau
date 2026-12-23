-- string-reverse-palindrome.luau
-- String reversal and palindrome detection. The reversal logic and
-- comparison are easy to mis-recover.

local function reverse(s: string): string
	local result = ""
	for i = #s, 1, -1 do
		result = result .. s:sub(i, i)
	end
	return result
end

assert(reverse("hello") == "olleh", "reverse failed")
assert(reverse("") == "", "reverse empty failed")
assert(reverse("a") == "a", "reverse single failed")

local function isPalindrome(s: string): boolean
	return s == reverse(s)
end

assert(isPalindrome("racecar"), "racecar should be palindrome")
assert(not isPalindrome("hello"), "hello should not be palindrome")
assert(isPalindrome(""), "empty should be palindrome")
assert(isPalindrome("a"), "single char should be palindrome")