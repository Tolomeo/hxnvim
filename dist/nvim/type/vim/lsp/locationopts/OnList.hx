package nvim.type.vim.lsp.locationopts;

@:structInit class OnList {
	/**
		Subset of `ctx` from |lsp-handler|.
	**/
	extern public var context : Null<{ var bufnr : Int; var method : String; }>;

	/**
		See |setqflist-what|
	**/
	extern public var items : lua.Table<Int, nvim.type.vim.quickfix.Entry>;

	/**
		Title for the list.
	**/
	extern public var title : Null<String>;

}