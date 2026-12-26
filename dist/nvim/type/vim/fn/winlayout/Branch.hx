package nvim.type.vim.fn.winlayout;

@:structInit class Branch {
	/**
		Node type
	**/
	extern public var 1 : String;

	/**
		children
	**/
	extern public var 2 : lua.Table<Int, haxe.extern.EitherType<nvim.type.vim.fn.winlayout.Branch, nvim.type.vim.fn.winlayout.Leaf>>;

}