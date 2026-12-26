package nvim.type.vim.tohtml;

@:structInit class State {
	extern public var background : String;

	extern public var bufnr : Int;

	extern public var conf : nvim.type.vim.tohtml.Opt;

	extern public var end_ : Int;

	extern public var font : String;

	extern public var foreground : String;

	extern public var highlights_name : lua.Table<Int, String>;

	extern public var opt : nvim.type.vim.Wo;

	extern public var start : Int;

	extern public var style : nvim.type.vim.tohtml.Styletable;

	extern public var tabstop : haxe.extern.EitherType<String, Bool>;

	extern public var title : haxe.extern.EitherType<String, Bool>;

	extern public var width : Int;

	extern public var winid : Int;

}