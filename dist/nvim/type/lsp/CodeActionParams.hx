package nvim.type.lsp;

/**
	The parameters of a {@link CodeActionRequest}.
**/
@:structInit class CodeActionParams {
	/**
		
		Context carrying additional information.
	**/
	extern public var context : nvim.type.lsp.CodeActionContext;

	/**
		
		An optional token that a server can use to report partial results (e.g. streaming) to
		the client.
	**/
	extern public var partialResultToken : Null<nvim.type.lsp.ProgressToken>;

	/**
		
		The range for which the command was invoked.
	**/
	extern public var range : nvim.type.lsp.Range;

	/**
		
		The document in which the command was invoked.
	**/
	extern public var textDocument : nvim.type.lsp.TextDocumentIdentifier;

	/**
		
		An optional token that a server can use to report work done progress.
	**/
	extern public var workDoneToken : Null<nvim.type.lsp.ProgressToken>;

}