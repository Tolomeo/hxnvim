package nvim.type.vim.tohtml.state;

@:structInit class Global {
	extern public var background : String;

	extern public var conf : nvim.type.vim.tohtml.Opt;

	extern public var font : String;

	extern public var foreground : String;

	extern public var highlights_name : lua.Table<Int, String>;

	extern public var title : haxe.extern.EitherType<String, Bool>;

}