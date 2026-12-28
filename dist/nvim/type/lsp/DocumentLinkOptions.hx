package nvim.type.lsp;

/**
	Provider options for a {@link DocumentLinkRequest}.
**/
@:structInit class DocumentLinkOptions {
	/**
		
		Document links have a resolve provider as well.
	**/
	extern public var resolveProvider : Null<Bool>;

	extern public var workDoneProgress : Null<Bool>;

}