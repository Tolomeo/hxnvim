package nvim.type.lsp;

/**
	Parameters of the document diagnostic request.
	
**/
@:structInit class DocumentDiagnosticParams {
	/**
		
		The additional identifier  provided during registration.
	**/
	extern public var identifier : Null<String>;

	/**
		
		An optional token that a server can use to report partial results (e.g. streaming) to
		the client.
	**/
	extern public var partialResultToken : Null<nvim.type.lsp.ProgressToken>;

	/**
		
		The result id of a previous response if provided.
	**/
	extern public var previousResultId : Null<String>;

	/**
		
		The text document.
	**/
	extern public var textDocument : nvim.type.lsp.TextDocumentIdentifier;

	/**
		
		An optional token that a server can use to report work done progress.
	**/
	extern public var workDoneToken : Null<nvim.type.lsp.ProgressToken>;

}