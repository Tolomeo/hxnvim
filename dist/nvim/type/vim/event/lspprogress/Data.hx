package nvim.type.vim.event.lspprogress;

@:structInit class Data {
	extern public var client_id : Int;

	extern public var params : nvim.type.lsp.ProgressParams;

}