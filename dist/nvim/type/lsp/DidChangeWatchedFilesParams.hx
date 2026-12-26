package nvim.type.lsp;

/**
	The watched files change notification's parameters.
**/
@:structInit class DidChangeWatchedFilesParams {
	/**
		
		The actual file events.
	**/
	extern public var changes : lua.Table<Int, nvim.type.lsp.FileEvent>;

}