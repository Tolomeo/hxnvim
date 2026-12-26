package nvim.type.vim.api.keyset;

@:structInit class GetAutocmds {
	@:optional
	extern public var buf : Null<haxe.extern.EitherType<Int, lua.Table<Int, Int>>>;

	@:optional
	extern public var buffer : Null<haxe.extern.EitherType<Int, lua.Table<Int, Int>>>;

	@:optional
	extern public var event : Null<haxe.extern.EitherType<nvim.type.vim.api.keyset.Events, lua.Table<Int, nvim.type.vim.api.keyset.Events>>>;

	@:optional
	extern public var group : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var id : Null<Int>;

	@:optional
	extern public var pattern : Null<haxe.extern.EitherType<String, lua.Table<Int, String>>>;

}