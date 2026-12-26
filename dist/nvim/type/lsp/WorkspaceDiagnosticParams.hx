package nvim.type.lsp;

/**
	Parameters of the workspace diagnostic request.
	
**/
@:structInit class WorkspaceDiagnosticParams {
	/**
		
		The additional identifier provided during registration.
	**/
	@:optional
	extern public var identifier : Null<String>;

	/**
		
		An optional token that a server can use to report partial results (e.g. streaming) to
		the client.
	**/
	@:optional
	extern public var partialResultToken : Null<nvim.type.lsp.ProgressToken>;

	/**
		
		The currently known diagnostic reports with their
		previous result ids.
	**/
	extern public var previousResultIds : lua.Table<Int, nvim.type.lsp.PreviousResultId>;

	/**
		
		An optional token that a server can use to report work done progress.
	**/
	@:optional
	extern public var workDoneToken : Null<nvim.type.lsp.ProgressToken>;

}