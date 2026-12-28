package nvim.type.vim.api.keyset;

@:structInit class ExecAutocmds {
	extern public var buf : Null<Int>;

	extern public var buffer : Null<Int>;

	extern public var data : Null<Any>;

	extern public var group : Null<haxe.extern.EitherType<String, Int>>;

	extern public var modeline : Null<Bool>;

	extern public var pattern : Null<haxe.extern.EitherType<String, lua.Table<Int, String>>>;

}