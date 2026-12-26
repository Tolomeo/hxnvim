package nvim.type.lsp;

/**
	Delete file options
**/
@:structInit class DeleteFileOptions {
	/**
		
		Ignore the operation if the file doesn't exist.
	**/
	@:optional
	extern public var ignoreIfNotExists : Null<Bool>;

	/**
		
		Delete the content recursively if a folder is denoted.
	**/
	@:optional
	extern public var recursive : Null<Bool>;

}