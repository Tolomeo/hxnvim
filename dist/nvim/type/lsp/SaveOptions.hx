package nvim.type.lsp;

/**
	Save options.
**/
@:structInit class SaveOptions {
	/**
		
		The client is supposed to include the content on save.
	**/
	@:optional
	extern public var includeText : Null<Bool>;

}