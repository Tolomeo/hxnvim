package nvim.type.vim.api.keyset;

@:structInit class GetAutocmds {
	extern public var buf : Null<haxe.extern.EitherType<Int, lua.Table<Int, Int>>>;

	extern public var buffer : Null<haxe.extern.EitherType<Int, lua.Table<Int, Int>>>;

	extern public var event : Null<haxe.extern.EitherType<nvim.type.vim.api.keyset.Events, lua.Table<Int, nvim.type.vim.api.keyset.Events>>>;

	extern public var group : Null<haxe.extern.EitherType<String, Int>>;

	extern public var id : Null<Int>;

	extern public var pattern : Null<haxe.extern.EitherType<String, lua.Table<Int, String>>>;

}