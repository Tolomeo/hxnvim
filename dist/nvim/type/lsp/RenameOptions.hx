package nvim.type.lsp;

/**
	Provider options for a {@link RenameRequest}.
**/
@:structInit class RenameOptions {
	/**
		
		Renames should be checked and tested before being executed.
		
	**/
	@:optional
	extern public var prepareProvider : Null<Bool>;

	@:optional
	extern public var workDoneProgress : Null<Bool>;

}