package nvim.type.vim.context;

/**
	 @nodoc
**/
@:structInit class Mods {
	extern public var bo : Null<lua.Table<String, Any>>;

	extern public var buf : Null<Int>;

	extern public var emsg_silent : Null<Bool>;

	extern public var env : Null<lua.Table<String, Any>>;

	extern public var go : Null<lua.Table<String, Any>>;

	extern public var hide : Null<Bool>;

	extern public var keepalt : Null<Bool>;

	extern public var keepjumps : Null<Bool>;

	extern public var keepmarks : Null<Bool>;

	extern public var keeppatterns : Null<Bool>;

	extern public var lockmarks : Null<Bool>;

	extern public var noautocmd : Null<Bool>;

	extern public var o : Null<lua.Table<String, Any>>;

	extern public var sandbox : Null<Bool>;

	extern public var silent : Null<Bool>;

	extern public var unsilent : Null<Bool>;

	extern public var win : Null<Int>;

	extern public var wo : Null<lua.Table<String, Any>>;

}