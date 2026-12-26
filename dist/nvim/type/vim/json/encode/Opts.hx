package nvim.type.vim.json.encode;

@:structInit class Opts {
	/**
		 @inlinedoc
		
		 Escape slash characters "/" in string values.
		 (default: `false`)
	**/
	@:optional
	extern public var escape_slash : Null<Bool>;

	/**
		
		 If non-empty, each value in a JSON object or array starts on a new line and is prefixed with
		 `indent` per nesting level. Adds a space after colons. Does not add a final newline.
		 (default: `""`)
	**/
	@:optional
	extern public var indent : Null<String>;

	/**
		
		 Sort object keys in alphabetical order.
		 (default: `false`)
	**/
	@:optional
	extern public var sort_keys : Null<Bool>;

}