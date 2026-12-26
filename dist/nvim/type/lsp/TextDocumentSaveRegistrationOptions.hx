package nvim.type.lsp;

/**
	Save registration options.
**/
@:structInit class TextDocumentSaveRegistrationOptions {
	/**
		
		A document selector to identify the scope of the registration. If set to null
		the document selector provided on the client side will be used.
	**/
	extern public var documentSelector : haxe.extern.EitherType<nvim.type.lsp.DocumentSelector, nvim.type.lsp.Null>;

	/**
		
		The client is supposed to include the content on save.
	**/
	@:optional
	extern public var includeText : Null<Bool>;

}