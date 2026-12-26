package nvim.type.vim.api.keyset;

@:structInit class ClearAutocmds {
	@:optional
	extern public var buf : Null<Int>;

	@:optional
	extern public var buffer : Null<Int>;

	@:optional
	extern public var event : Null<haxe.extern.EitherType<nvim.type.vim.api.keyset.Events, lua.Table<Int, nvim.type.vim.api.keyset.Events>>>;

	@:optional
	extern public var group : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var pattern : Null<haxe.extern.EitherType<String, lua.Table<Int, String>>>;

}