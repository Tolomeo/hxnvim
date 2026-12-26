package nvim.type.lsp;

/**
	The options to register for file operations.
	
**/
@:structInit class FileOperationRegistrationOptions {
	/**
		
		The actual filters.
	**/
	extern public var filters : lua.Table<Int, nvim.type.lsp.FileOperationFilter>;

}