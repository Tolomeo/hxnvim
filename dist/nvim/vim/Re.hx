package nvim.vim;

@:native("vim.re") extern class Re {
	/**
		 Compiles the given {string} and returns an equivalent LPeg pattern. The given string may define
		 either an expression or a grammar. The optional {defs} table provides extra Lua values to be used
		 by the pattern.
	**/
	static function compile(p:Any, defs:Any):Dynamic;

	@:native("find")
	private static function __find(s:Any, p:Any, i:Any):nvim.helper.Multireturn<Dynamic, Null<Dynamic>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Searches the given {pattern} in the given {subject}. If it finds a match, returns the index
		 where this occurrence starts and the index where it ends. Otherwise, returns nil.
		
		 An optional numeric argument {init} makes the search starts at that position in the subject
		 string. As usual in Lua libraries, a negative value counts from the end.
		
		@*return* — : the index where the occurrence starts, nil if no match
		
		@*return* — : the index where the occurrence ends, nil if no match
	**/
	inline static function find(s:Any, p:Any, i:Any):nvim.helper.Multireturn.Return2<Dynamic, Null<Dynamic>> {
		return __find(s, p, i);
	}

	/**
		 Does a global substitution, replacing all occurrences of {pattern} in the given {subject} by
		 {replacement}.
	**/
	static function gsub(s:Any, p:Any, rep:Any):Dynamic;

	/**
		 Matches the given {pattern} against the given {subject}, returning all captures.
		See: [vim.lpeg.match](file:///usr/local/share/nvim/runtime/lua/vim/_meta/lpeg.lua#65#9) ()
	**/
	static function match(s:Any, p:Any, i:Any):Dynamic;

	/**
		 Updates the pre-defined character classes to the current locale.
	**/
	static function updatelocale():Dynamic;

}