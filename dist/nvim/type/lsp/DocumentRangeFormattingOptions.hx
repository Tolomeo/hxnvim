package nvim.type.lsp;

/**
	Provider options for a {@link DocumentRangeFormattingRequest}.
**/
@:structInit class DocumentRangeFormattingOptions {
	/**
		
		Whether the server supports formatting multiple ranges at once.
		
	**/
	@:optional
	extern public var rangesSupport : Null<Bool>;

	@:optional
	extern public var workDoneProgress : Null<Bool>;

}