package nvim.type.lsp;

/**
	An event describing a file change.
**/
@:structInit class FileEvent {
	/**
		
		The change type.
	**/
	extern public var type : nvim.type.lsp.FileChangeType;

	/**
		
		The file's uri.
	**/
	extern public var uri : nvim.type.lsp.DocumentUri;

}