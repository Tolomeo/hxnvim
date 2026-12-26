package nvim.type.lsp;

/**
	Structural changes to cells in a notebook document.
	
**/
@:structInit class NotebookDocumentCellChangeStructure {
	/**
		
		The change to the cell array.
	**/
	extern public var array : nvim.type.lsp.NotebookCellArrayChange;

	/**
		
		Additional closed cell text documents.
	**/
	@:optional
	extern public var didClose : Null<lua.Table<Int, nvim.type.lsp.TextDocumentIdentifier>>;

	/**
		
		Additional opened cell text documents.
	**/
	@:optional
	extern public var didOpen : Null<lua.Table<Int, nvim.type.lsp.TextDocumentItem>>;

}