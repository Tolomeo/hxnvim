package nvim.type.vim.fn.getwininfo.ret;

@:structInit class Item {
	extern public var botline : Int;

	extern public var bufnr : Int;

	extern public var height : Int;

	extern public var leftcol : Int;

	extern public var loclist : Int;

	extern public var quickfix : Int;

	extern public var tabnr : Int;

	extern public var terminal : Int;

	extern public var textoff : Int;

	extern public var topline : Int;

	extern public var variables : lua.Table<String, Any>;

	extern public var width : Int;

	extern public var winbar : Int;

	extern public var wincol : Int;

	extern public var winid : Int;

	extern public var winnr : Int;

	extern public var winrow : Int;

}