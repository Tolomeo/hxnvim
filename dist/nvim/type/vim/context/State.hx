package nvim.type.vim.context;

/**
	 @nodoc
**/
@:structInit class State {
	extern public var bo : Null<lua.Table<String, Any>>;

	extern public var env : Null<lua.Table<String, Any>>;

	extern public var go : Null<lua.Table<String, Any>>;

	extern public var wo : Null<lua.Table<String, Any>>;

}