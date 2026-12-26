package nvim.type.lsp;

/**
	A change describing how to move a `NotebookCell`
	array from state S to S'.
	
**/
@:structInit class NotebookCellArrayChange {
	/**
		
		The new cells, if any
	**/
	@:optional
	extern public var cells : Null<lua.Table<Int, nvim.type.lsp.NotebookCell>>;

	/**
		
		The deleted cells
	**/
	extern public var deleteCount : nvim.type.Uinteger;

	/**
		
		The start oftest of the cell that changed.
	**/
	extern public var start : nvim.type.Uinteger;

}