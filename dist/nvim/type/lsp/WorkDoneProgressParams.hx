package nvim.type.lsp;

@:structInit class WorkDoneProgressParams {
	/**
		
		An optional token that a server can use to report work done progress.
	**/
	extern public var workDoneToken : Null<nvim.type.lsp.ProgressToken>;

}