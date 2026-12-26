package nvim.type.lsp;

/**
	Registration options for a {@link DocumentSymbolRequest}.
**/
@:structInit class DocumentSymbolRegistrationOptions {
	/**
		
		A document selector to identify the scope of the registration. If set to null
		the document selector provided on the client side will be used.
	**/
	extern public var documentSelector : haxe.extern.EitherType<nvim.type.lsp.DocumentSelector, nvim.type.lsp.Null>;

	/**
		
		A human-readable string that is shown when multiple outlines trees
		are shown for the same document.
		
	**/
	@:optional
	extern public var label : Null<String>;

	@:optional
	extern public var workDoneProgress : Null<Bool>;

}