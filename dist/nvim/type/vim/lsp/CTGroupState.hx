package nvim.type.vim.lsp;

@:structInit class CTGroupState {
	extern public var buffers : lua.Table<Int, nvim.type.vim.lsp.CTBufferState>;

	/**
		clients using this state. {client_id, client}
	**/
	extern public var clients : lua.Table<Int, nvim.type.vim.lsp.Client>;

	/**
		debounce duration in ms
	**/
	extern public var debounce : Int;

}