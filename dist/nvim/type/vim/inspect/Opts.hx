package nvim.type.vim.inspect;

/**
	 @nodoc
**/
@:structInit class Opts {
	extern public var depth : Null<Int>;

	extern public var newline : Null<String>;

	extern public var process : Null<(item:Any, path:lua.Table<Int, String>) -> Any>;

}