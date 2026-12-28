package nvim.type.lsp;

/**
	Rename file options
**/
@:structInit class RenameFileOptions {
	/**
		
		Ignores if target exists.
	**/
	extern public var ignoreIfExists : Null<Bool>;

	/**
		
		Overwrite target if existing. Overwrite wins over `ignoreIfExists`
	**/
	extern public var overwrite : Null<Bool>;

}