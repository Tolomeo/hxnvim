package nvim.type.lsp;

/**
	Options to create a file.
**/
@:structInit class CreateFileOptions {
	/**
		
		Ignore if exists.
	**/
	@:optional
	extern public var ignoreIfExists : Null<Bool>;

	/**
		
		Overwrite existing file. Overwrite wins over `ignoreIfExists`
	**/
	@:optional
	extern public var overwrite : Null<Bool>;

}