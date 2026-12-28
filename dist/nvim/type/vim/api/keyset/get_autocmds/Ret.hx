package nvim.type.vim.api.keyset.get_autocmds;

@:structInit class Ret {
	extern public var buf : Null<Int>;

	extern public var buflocal : Null<Bool>;

	extern public var callback : Null<haxe.Constraints.Function>;

	extern public var command : Null<String>;

	extern public var desc : Null<String>;

	extern public var event : Null<String>;

	extern public var group : Null<Int>;

	extern public var group_name : Null<Int>;

	extern public var id : Null<Int>;

	extern public var once : Null<Bool>;

	extern public var pattern : Null<String>;

}