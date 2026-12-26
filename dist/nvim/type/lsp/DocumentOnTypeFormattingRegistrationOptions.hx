package nvim.type.lsp;

/**
	Registration options for a {@link DocumentOnTypeFormattingRequest}.
**/
@:structInit class DocumentOnTypeFormattingRegistrationOptions {
	/**
		
		A document selector to identify the scope of the registration. If set to null
		the document selector provided on the client side will be used.
	**/
	extern public var documentSelector : haxe.extern.EitherType<nvim.type.lsp.DocumentSelector, nvim.type.lsp.Null>;

	/**
		
		A character on which formatting should be triggered, like `{`.
	**/
	extern public var firstTriggerCharacter : String;

	/**
		
		More trigger characters.
	**/
	@:optional
	extern public var moreTriggerCharacter : Null<lua.Table<Int, String>>;

}