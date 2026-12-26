package nvim.type.lsp;

/**
	The parameters sent in notifications/requests for user-initiated deletes of
	files.
	
**/
@:structInit class DeleteFilesParams {
	/**
		
		An array of all files/folders deleted in this operation.
	**/
	extern public var files : lua.Table<Int, nvim.type.lsp.FileDelete>;

}