package nvim.type.vim.fn.getjumplist.ret;

@:structInit class Item {
	extern public var bufnr : Int;

	extern public var col : Int;

	extern public var coladd : Int;

	@:optional
	extern public var filename : Null<String>;

	extern public var lnum : Int;

}