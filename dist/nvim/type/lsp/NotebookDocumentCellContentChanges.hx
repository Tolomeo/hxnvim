package nvim.type.lsp;

/**
	Content changes to a cell in a notebook document.
	
**/
@:structInit class NotebookDocumentCellContentChanges {
	extern public var changes : lua.Table<Int, nvim.type.lsp.TextDocumentContentChangeEvent>;

	extern public var document : nvim.type.lsp.VersionedTextDocumentIdentifier;

}