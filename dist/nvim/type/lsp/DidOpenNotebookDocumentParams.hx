package nvim.type.lsp;

/**
	The params sent in an open notebook document notification.
	
**/
@:structInit class DidOpenNotebookDocumentParams {
	/**
		
		The text documents that represent the content
		of a notebook cell.
	**/
	extern public var cellTextDocuments : lua.Table<Int, nvim.type.lsp.TextDocumentItem>;

	/**
		
		The notebook document that got opened.
	**/
	extern public var notebookDocument : nvim.type.lsp.NotebookDocument;

}