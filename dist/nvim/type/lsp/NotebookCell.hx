package nvim.type.lsp;

/**
	A notebook cell.
	
	A cell's document URI must be unique across ALL notebook
	cells and can therefore be used to uniquely identify a
	notebook cell or the cell's text document.
	
**/
@:structInit class NotebookCell {
	/**
		
		The URI of the cell's text document
		content.
	**/
	extern public var document : nvim.type.lsp.DocumentUri;

	/**
		
		Additional execution summary information
		if supported by the client.
	**/
	@:optional
	extern public var executionSummary : Null<nvim.type.lsp.ExecutionSummary>;

	/**
		
		The cell's kind
	**/
	extern public var kind : nvim.type.lsp.NotebookCellKind;

	/**
		
		Additional metadata stored with the cell.
		
		Note: should always be an object literal (e.g. LSPObject)
	**/
	@:optional
	extern public var metadata : Null<nvim.type.lsp.LSPObject>;

}