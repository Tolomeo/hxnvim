package nvim.type.lsp;

/**
	Represents information on a file/folder create.
	
**/
@:structInit class FileCreate {
	/**
		
		A file:// URI for the location of the file/folder being created.
	**/
	extern public var uri : String;

}