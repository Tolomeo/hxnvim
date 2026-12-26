package nvim.type.lsp;

/**
	A change event for a notebook document.
	
**/
@:structInit class NotebookDocumentChangeEvent {
	/**
		
		Changes to cells
	**/
	@:optional
	extern public var cells : Null<nvim.type.lsp.NotebookDocumentCellChanges>;

	/**
		
		The changed meta data if any.
		
		Note: should always be an object literal (e.g. LSPObject)
	**/
	@:optional
	extern public var metadata : Null<nvim.type.lsp.LSPObject>;

}