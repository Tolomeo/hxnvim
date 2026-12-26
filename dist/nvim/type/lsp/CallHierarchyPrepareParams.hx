package nvim.type.lsp;

/**
	The parameter of a `textDocument/prepareCallHierarchy` request.
	
**/
@:structInit class CallHierarchyPrepareParams {
	/**
		
		The position inside the text document.
	**/
	extern public var position : nvim.type.lsp.Position;

	/**
		
		The text document.
	**/
	extern public var textDocument : nvim.type.lsp.TextDocumentIdentifier;

	/**
		
		An optional token that a server can use to report work done progress.
	**/
	@:optional
	extern public var workDoneToken : Null<nvim.type.lsp.ProgressToken>;

}