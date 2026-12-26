package nvim.type.lsp;

/**
	Represents information on a file/folder delete.
	
**/
@:structInit class FileDelete {
	/**
		
		A file:// URI for the location of the file/folder being deleted.
	**/
	extern public var uri : String;

}