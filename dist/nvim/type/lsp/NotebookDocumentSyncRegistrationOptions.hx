package nvim.type.lsp;

/**
	Registration options specific to a notebook.
	
**/
@:structInit class NotebookDocumentSyncRegistrationOptions {
	/**
		
		The id used to register the request. The id can be used to deregister
		the request again. See also Registration#id.
	**/
	@:optional
	extern public var id : Null<String>;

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