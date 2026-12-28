package nvim.type.lsp;

/**
	Provider options for a {@link RenameRequest}.
**/
@:structInit class RenameOptions {
	/**
		
		Renames should be checked and tested before being executed.
		
	**/
	extern public var prepareProvider : Null<Bool>;

	extern public var workDoneProgress : Null<Bool>;

}