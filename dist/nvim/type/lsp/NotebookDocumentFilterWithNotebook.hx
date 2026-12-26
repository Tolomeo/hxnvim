package nvim.type.lsp;

@:structInit class NotebookDocumentFilterWithNotebook {
	/**
		
		The cells of the matching notebook to be synced.
	**/
	@:optional
	extern public var cells : Null<lua.Table<Int, nvim.type.lsp.NotebookCellLanguage>>;

	/**
		
		The notebook to be synced If a string
		value is provided it matches against the
		notebook type. '*' matches every notebook.
	**/
	extern public var notebook : haxe.extern.EitherType<String, nvim.type.lsp.NotebookDocumentFilter>;

}