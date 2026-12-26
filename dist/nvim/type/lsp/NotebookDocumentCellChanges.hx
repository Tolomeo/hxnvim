package nvim.type.lsp;

/**
	Cell changes to a notebook document.
	
**/
@:structInit class NotebookDocumentCellChanges {
	/**
		
		Changes to notebook cells properties like its
		kind, execution summary or metadata.
	**/
	@:optional
	extern public var data : Null<lua.Table<Int, nvim.type.lsp.NotebookCell>>;

	/**
		
		Changes to the cell structure to add or
		remove cells.
	**/
	@:optional
	extern public var structure : Null<nvim.type.lsp.NotebookDocumentCellChangeStructure>;

	/**
		
		Changes to the text content of notebook cells.
	**/
	@:optional
	extern public var textContent : Null<lua.Table<Int, nvim.type.lsp.NotebookDocumentCellContentChanges>>;

}