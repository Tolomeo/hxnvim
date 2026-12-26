package nvim.type.lsp;

/**
	Completion parameters
**/
@:structInit class CompletionParams {
	/**
		
		The completion context. This is only available it the client specifies
		to send this using the client capability `textDocument.completion.contextSupport === true`
	**/
	@:optional
	extern public var context : Null<nvim.type.lsp.CompletionContext>;

	/**
		
		An optional token that a server can use to report partial results (e.g. streaming) to
		the client.
	**/
	@:optional
	extern public var partialResultToken : Null<nvim.type.lsp.ProgressToken>;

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