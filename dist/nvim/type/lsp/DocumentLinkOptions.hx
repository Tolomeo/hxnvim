package nvim.type.lsp;

/**
	Provider options for a {@link DocumentLinkRequest}.
**/
@:structInit class DocumentLinkOptions {
	/**
		
		Document links have a resolve provider as well.
	**/
	@:optional
	extern public var resolveProvider : Null<Bool>;

	@:optional
	extern public var workDoneProgress : Null<Bool>;

}