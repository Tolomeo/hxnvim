package nvim.type.lsp;

/**
	Provider options for a {@link DocumentHighlightRequest}.
**/
@:structInit class DocumentHighlightOptions {
	@:optional
	extern public var workDoneProgress : Null<Bool>;

}