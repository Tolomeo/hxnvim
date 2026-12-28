package nvim.type.vim.api.keyset;

@:structInit class ClearAutocmds {
	extern public var buf : Null<Int>;

	extern public var buffer : Null<Int>;

	extern public var event : Null<haxe.extern.EitherType<nvim.type.vim.api.keyset.Events, lua.Table<Int, nvim.type.vim.api.keyset.Events>>>;

	extern public var group : Null<haxe.extern.EitherType<String, Int>>;

	extern public var pattern : Null<haxe.extern.EitherType<String, lua.Table<Int, String>>>;

}