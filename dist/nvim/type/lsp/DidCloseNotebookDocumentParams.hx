package nvim.type.lsp;

/**
	The params sent in a close notebook document notification.
	
**/
@:structInit class DidCloseNotebookDocumentParams {
	/**
		
		The text documents that represent the content
		of a notebook cell that got closed.
	**/
	extern public var cellTextDocuments : lua.Table<Int, nvim.type.lsp.TextDocumentIdentifier>;

	/**
		
		The notebook document that got closed.
	**/
	extern public var notebookDocument : nvim.type.lsp.NotebookDocumentIdentifier;

}