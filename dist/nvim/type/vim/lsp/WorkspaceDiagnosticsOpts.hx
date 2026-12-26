package nvim.type.vim.lsp;

@:structInit class WorkspaceDiagnosticsOpts {
	/**
		 @inlinedoc
		
		 Only request diagnostics from the indicated client. If nil, the request is sent to all clients.
	**/
	@:optional
	extern public var client_id : Null<Int>;

}