package nvim.type.vim.api.keyset;

@:structInit class Cmd {
	@:optional
	extern public var addr : Null<String>;

	@:optional
	extern public var args : Null<lua.Table<Int, String>>;

	@:optional
	extern public var bang : Null<Bool>;

	@:optional
	extern public var cmd : Null<String>;

	@:optional
	extern public var count : Null<Int>;

	@:optional
	extern public var magic : Null<nvim.type.vim.api.keyset.cmd.Magic>;

	@:optional
	extern public var mods : Null<nvim.type.vim.api.keyset.cmd.Mods>;

	@:optional
	extern public var nargs : Null<haxe.extern.EitherType<Int, String>>;

	@:optional
	extern public var nextcmd : Null<String>;

	@:optional
	extern public var range : Null<lua.Table<Int, Int>>;

	@:optional
	extern public var reg : Null<String>;

}