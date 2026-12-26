package nvim.type.vim.api.keyset;

@:structInit class ExecAutocmds {
	@:optional
	extern public var buf : Null<Int>;

	@:optional
	extern public var buffer : Null<Int>;

	@:optional
	extern public var data : Null<Any>;

	@:optional
	extern public var group : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var modeline : Null<Bool>;

	@:optional
	extern public var pattern : Null<haxe.extern.EitherType<String, lua.Table<Int, String>>>;

}