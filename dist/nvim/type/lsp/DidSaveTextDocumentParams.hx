package nvim.type.lsp;

/**
	The parameters sent in a save text document notification
**/
@:structInit class DidSaveTextDocumentParams {
	/**
		
		Optional the content when saved. Depends on the includeText value
		when the save notification was requested.
	**/
	@:optional
	extern public var text : Null<String>;

	/**
		
		The document that was saved.
	**/
	extern public var textDocument : nvim.type.lsp.TextDocumentIdentifier;

}