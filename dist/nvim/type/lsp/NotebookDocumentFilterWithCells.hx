package nvim.type.lsp;

@:structInit class NotebookDocumentFilterWithCells {
	/**
		
		The cells of the matching notebook to be synced.
	**/
	extern public var cells : lua.Table<Int, nvim.type.lsp.NotebookCellLanguage>;

	/**
		
		The notebook to be synced If a string
		value is provided it matches against the
		notebook type. '*' matches every notebook.
	**/
	@:optional
	extern public var notebook : Null<haxe.extern.EitherType<String, nvim.type.lsp.NotebookDocumentFilter>>;

}