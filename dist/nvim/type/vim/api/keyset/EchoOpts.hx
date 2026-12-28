package nvim.type.vim.api.keyset;

@:structInit class EchoOpts {
	extern public var _truncate : Null<Bool>;

	extern public var data : Null<lua.Table<String, Any>>;

	extern public var err : Null<Bool>;

	extern public var id : Null<haxe.extern.EitherType<String, Int>>;

	extern public var kind : Null<String>;

	extern public var percent : Null<Int>;

	extern public var source : Null<String>;

	extern public var status : Null<String>;

	extern public var title : Null<String>;

	extern public var verbose : Null<Bool>;

}