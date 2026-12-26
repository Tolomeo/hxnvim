package nvim.type.vim.json.decode;

@:structInit class Opts {
	/**
		 @inlinedoc
		
		 Convert `null` in JSON objects and/or arrays to Lua `nil` instead of |vim.NIL|.
		 (default: `nil`)
	**/
	@:optional
	extern public var luanil : Null<{ @:optional
	var object : Null<Bool>; @:optional
	var array : Null<Bool>; }>;

	/**
		
		 Allows JavaScript-style comments within JSON data. Comments are treated as whitespace and may
		 appear anywhere whitespace is valid in JSON. Supports single-line comments beginning with '//'
		 and block comments enclosed with '/*' and '*\/'.
		 (default: `false`)
	**/
	@:optional
	extern public var skip_comments : Null<Bool>;

}