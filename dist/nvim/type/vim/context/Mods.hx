package nvim.type.vim.context;

/**
	 @nodoc
**/
@:structInit class Mods {
	@:optional
	extern public var bo : Null<lua.Table<String, Any>>;

	@:optional
	extern public var buf : Null<Int>;

	@:optional
	extern public var emsg_silent : Null<Bool>;

	@:optional
	extern public var env : Null<lua.Table<String, Any>>;

	@:optional
	extern public var go : Null<lua.Table<String, Any>>;

	@:optional
	extern public var hide : Null<Bool>;

	@:optional
	extern public var keepalt : Null<Bool>;

	@:optional
	extern public var keepjumps : Null<Bool>;

	@:optional
	extern public var keepmarks : Null<Bool>;

	@:optional
	extern public var keeppatterns : Null<Bool>;

	@:optional
	extern public var lockmarks : Null<Bool>;

	@:optional
	extern public var noautocmd : Null<Bool>;

	@:optional
	extern public var o : Null<lua.Table<String, Any>>;

	@:optional
	extern public var sandbox : Null<Bool>;

	@:optional
	extern public var silent : Null<Bool>;

	@:optional
	extern public var unsilent : Null<Bool>;

	@:optional
	extern public var win : Null<Int>;

	@:optional
	extern public var wo : Null<lua.Table<String, Any>>;

}