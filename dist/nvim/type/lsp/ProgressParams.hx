package nvim.type.lsp;

@:structInit class ProgressParams {
	/**
		
		The progress token provided by the client or server.
	**/
	extern public var token : nvim.type.lsp.ProgressToken;

	/**
		
		The progress data.
	**/
	extern public var value : nvim.type.lsp.LSPAny;

}