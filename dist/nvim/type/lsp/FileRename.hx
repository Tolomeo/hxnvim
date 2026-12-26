package nvim.type.lsp;

/**
	Represents information on a file/folder rename.
	
**/
@:structInit class FileRename {
	/**
		
		A file:// URI for the new location of the file/folder being renamed.
	**/
	extern public var newUri : String;

	/**
		
		A file:// URI for the original location of the file/folder being renamed.
	**/
	extern public var oldUri : String;

}