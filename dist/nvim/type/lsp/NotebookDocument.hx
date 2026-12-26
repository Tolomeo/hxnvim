package nvim.type.lsp;

/**
	A notebook document.
	
**/
@:structInit class NotebookDocument {
	/**
		
		The cells of a notebook.
	**/
	extern public var cells : lua.Table<Int, nvim.type.lsp.NotebookCell>;

	/**
		
		Additional metadata stored with the notebook
		document.
		
		Note: should always be an object literal (e.g. LSPObject)
	**/
	@:optional
	extern public var metadata : Null<nvim.type.lsp.LSPObject>;

	/**
		
		The type of the notebook.
	**/
	extern public var notebookType : String;

	/**
		
		The notebook document's uri.
	**/
	extern public var uri : nvim.type.lsp.URI;

	/**
		
		The version number of this document (it will increase after each
		change, including undo/redo).
	**/
	extern public var version : Int;

}