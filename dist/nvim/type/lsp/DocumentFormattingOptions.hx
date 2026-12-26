package nvim.type.lsp;

/**
	Provider options for a {@link DocumentFormattingRequest}.
**/
@:structInit class DocumentFormattingOptions {
	@:optional
	extern public var workDoneProgress : Null<Bool>;

}