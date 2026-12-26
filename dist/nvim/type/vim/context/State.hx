package nvim.type.vim.context;

/**
	 @nodoc
**/
@:structInit class State {
	@:optional
	extern public var bo : Null<lua.Table<String, Any>>;

	@:optional
	extern public var env : Null<lua.Table<String, Any>>;

	@:optional
	extern public var go : Null<lua.Table<String, Any>>;

	@:optional
	extern public var wo : Null<lua.Table<String, Any>>;

}