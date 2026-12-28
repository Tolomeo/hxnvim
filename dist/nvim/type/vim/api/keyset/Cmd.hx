package nvim.type.vim.api.keyset;

@:structInit class Cmd {
	extern public var addr : Null<String>;

	extern public var args : Null<lua.Table<Int, String>>;

	extern public var bang : Null<Bool>;

	extern public var cmd : Null<String>;

	extern public var count : Null<Int>;

	extern public var magic : Null<nvim.type.vim.api.keyset.cmd.Magic>;

	extern public var mods : Null<nvim.type.vim.api.keyset.cmd.Mods>;

	extern public var nargs : Null<haxe.extern.EitherType<Int, String>>;

	extern public var nextcmd : Null<String>;

	extern public var range : Null<lua.Table<Int, Int>>;

	extern public var reg : Null<String>;

}