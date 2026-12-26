package nvim.type.lsp;

/**
	Describe options to be used when registered for text document change events.
**/
@:structInit class TextDocumentChangeRegistrationOptions {
	/**
		
		A document selector to identify the scope of the registration. If set to null
		the document selector provided on the client side will be used.
	**/
	extern public var documentSelector : haxe.extern.EitherType<nvim.type.lsp.DocumentSelector, nvim.type.lsp.Null>;

	/**
		
		How documents are synced to the server.
	**/
	extern public var syncKind : nvim.type.lsp.TextDocumentSyncKind;

}