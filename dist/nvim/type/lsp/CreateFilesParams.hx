package nvim.type.lsp;

/**
	The parameters sent in notifications/requests for user-initiated creation of
	files.
	
**/
@:structInit class CreateFilesParams {
	/**
		
		An array of all files/folders created in this operation.
	**/
	extern public var files : lua.Table<Int, nvim.type.lsp.FileCreate>;

}