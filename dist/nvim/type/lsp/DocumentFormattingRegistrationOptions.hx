package nvim.type.lsp;

/**
	Registration options for a {@link DocumentFormattingRequest}.
**/
@:structInit class DocumentFormattingRegistrationOptions {
	/**
		
		A document selector to identify the scope of the registration. If set to null
		the document selector provided on the client side will be used.
	**/
	extern public var documentSelector : haxe.extern.EitherType<nvim.type.lsp.DocumentSelector, nvim.type.lsp.Null>;

	@:optional
	extern public var workDoneProgress : Null<Bool>;

}