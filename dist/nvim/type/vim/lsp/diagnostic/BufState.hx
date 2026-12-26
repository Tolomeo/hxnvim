package nvim.type.vim.lsp.diagnostic;

@:structInit class BufState {
	/**
		Latest responded `resultId`, keyed by `client_id.identifier`
	**/
	extern public var client_result_id : lua.Table<String, String>;

	/**
		Whether diagnostics are being updated via document pull, workspace pull, or disabled.
	**/
	extern public var pull_kind : String;

}