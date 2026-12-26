package nvim.type.vim.inspect;

/**
	 @nodoc
**/
@:structInit class Opts {
	@:optional
	extern public var depth : Null<Int>;

	@:optional
	extern public var newline : Null<String>;

	@:optional
	extern public var process : Null<(item:Any, path:lua.Table<Int, String>) -> Any>;

}