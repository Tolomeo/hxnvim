package nvim.type.lsp;

/**
	A literal to identify a notebook document in the client.
	
**/
@:structInit class NotebookDocumentIdentifier {
	/**
		
		The notebook document's uri.
	**/
	extern public var uri : nvim.type.lsp.URI;

}