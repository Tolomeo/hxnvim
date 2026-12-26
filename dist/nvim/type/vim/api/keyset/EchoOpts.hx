package nvim.type.vim.api.keyset;

@:structInit class EchoOpts {
	@:optional
	extern public var _truncate : Null<Bool>;

	@:optional
	extern public var data : Null<lua.Table<String, Any>>;

	@:optional
	extern public var err : Null<Bool>;

	@:optional
	extern public var id : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var kind : Null<String>;

	@:optional
	extern public var percent : Null<Int>;

	@:optional
	extern public var source : Null<String>;

	@:optional
	extern public var status : Null<String>;

	@:optional
	extern public var title : Null<String>;

	@:optional
	extern public var verbose : Null<Bool>;

}