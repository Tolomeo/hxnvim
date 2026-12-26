package nvim.type.lsp;

/**
	The params sent in a save notebook document notification.
	
**/
@:structInit class DidSaveNotebookDocumentParams {
	/**
		
		The notebook document that got saved.
	**/
	extern public var notebookDocument : nvim.type.lsp.NotebookDocumentIdentifier;

}