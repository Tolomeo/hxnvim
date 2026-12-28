package nvim.type.lsp;

/**
	Options to create a file.
**/
@:structInit class CreateFileOptions {
	/**
		
		Ignore if exists.
	**/
	extern public var ignoreIfExists : Null<Bool>;

	/**
		
		Overwrite existing file. Overwrite wins over `ignoreIfExists`
	**/
	extern public var overwrite : Null<Bool>;

}