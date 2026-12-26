package nvim.type.lsp;

/**
	A notebook cell text document filter denotes a cell text
	document by different properties.
	
**/
@:structInit class NotebookCellTextDocumentFilter {
	/**
		
		A language id like `python`.
		
		Will be matched against the language id of the
		notebook cell document. '*' matches every language.
	**/
	@:optional
	extern public var language : Null<String>;

	/**
		
		A filter that matches against the notebook
		containing the notebook cell. If a string
		value is provided it matches against the
		notebook type. '*' matches every notebook.
	**/
	extern public var notebook : haxe.extern.EitherType<String, nvim.type.lsp.NotebookDocumentFilter>;

}