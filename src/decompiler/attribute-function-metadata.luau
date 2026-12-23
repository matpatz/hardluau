-- attribute-function-metadata.luau
-- Function attributes (@native, @deprecated). The decompiler must preserve
-- the attribute metadata and not lose it during decompilation.

@native
local function nativeAdd(a: number, b: number): number
	return a + b
end

assert(nativeAdd(1, 2) == 3, "nativeAdd failed")

@deprecated
local function oldFunc(x: number): number
	return x * 2
end

assert(oldFunc(5) == 10, "oldFunc failed")

-- Multiple attributes
@native @deprecated
local function multiAttr(x: number): number
	return x * 3
end

assert(multiAttr(4) == 12, "multiAttr failed")

-- Attribute on anonymous function
local anon = @native function()
	return 42
end

assert(anon() == 42, "anonymous function with attribute failed")