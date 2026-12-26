package nvim.type.lsp;

@:structInit class WorkDoneProgressCancelParams {
	/**
		
		The token to be used to report progress.
	**/
	extern public var token : nvim.type.lsp.ProgressToken;

}