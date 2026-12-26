package nvim.type.vim.api.keyset.get_autocmds;

@:structInit class Ret {
	@:optional
	extern public var buf : Null<Int>;

	@:optional
	extern public var buflocal : Null<Bool>;

	@:optional
	extern public var callback : Null<haxe.Constraints.Function>;

	@:optional
	extern public var command : Null<String>;

	@:optional
	extern public var desc : Null<String>;

	@:optional
	extern public var event : Null<String>;

	@:optional
	extern public var group : Null<Int>;

	@:optional
	extern public var group_name : Null<Int>;

	@:optional
	extern public var id : Null<Int>;

	@:optional
	extern public var once : Null<Bool>;

	@:optional
	extern public var pattern : Null<String>;

}