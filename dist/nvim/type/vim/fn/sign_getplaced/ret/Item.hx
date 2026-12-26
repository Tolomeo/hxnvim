package nvim.type.vim.fn.sign_getplaced.ret;

@:structInit class Item {
	extern public var bufnr : Int;

	extern public var signs : lua.Table<Int, nvim.type.vim.fn.Sign>;

}