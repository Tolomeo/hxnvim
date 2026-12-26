package nvim.type.lsp;

/**
	A literal to identify a text document in the client.
**/
@:structInit class TextDocumentIdentifier {
	/**
		
		The text document's uri.
	**/
	extern public var uri : nvim.type.lsp.DocumentUri;

}