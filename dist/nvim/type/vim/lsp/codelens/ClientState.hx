package nvim.type.vim.lsp.codelens;

@:structInit class ClientState {
	extern public var namespace : Int;

	/**
		row -> lens
	**/
	extern public var row_lenses : lua.Table<Int, lua.Table<Int, nvim.type.lsp.CodeLens>>;

}