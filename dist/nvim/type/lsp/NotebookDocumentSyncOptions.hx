package nvim.type.lsp;

/**
	Options specific to a notebook plus its cells
	to be synced to the server.
	
	If a selector provides a notebook document
	filter but no cell selector all cells of a
	matching notebook document will be synced.
	
	If a selector provides no notebook document
	filter but only a cell selector all notebook
	document that contain at least one matching
	cell will be synced.
	
**/
@:structInit class NotebookDocumentSyncOptions {
	/**
		
		The notebooks to be synced
	**/
	extern public var notebookSelector : lua.Table<Int, haxe.extern.EitherType<nvim.type.lsp.NotebookDocumentFilterWithCells, nvim.type.lsp.NotebookDocumentFilterWithNotebook>>;

	/**
		
		Whether save notification should be forwarded to
		the server. Will only be honored if mode === `notebook`.
	**/
	@:optional
	extern public var save : Null<Bool>;

}