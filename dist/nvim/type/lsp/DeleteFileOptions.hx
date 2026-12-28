package nvim.type.lsp;

/**
	Delete file options
**/
@:structInit class DeleteFileOptions {
	/**
		
		Ignore the operation if the file doesn't exist.
	**/
	extern public var ignoreIfNotExists : Null<Bool>;

	/**
		
		Delete the content recursively if a folder is denoted.
	**/
	extern public var recursive : Null<Bool>;

}