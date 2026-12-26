package nvim.type.lsp;

/**
	The parameters sent in notifications/requests for user-initiated renames of
	files.
	
**/
@:structInit class RenameFilesParams {
	/**
		
		An array of all files/folders renamed in this operation. When a folder is renamed, only
		the folder will be included, and not its children.
	**/
	extern public var files : lua.Table<Int, nvim.type.lsp.FileRename>;

}