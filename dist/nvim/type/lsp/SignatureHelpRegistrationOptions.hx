package nvim.type.lsp;

/**
	Registration options for a {@link SignatureHelpRequest}.
**/
@:structInit class SignatureHelpRegistrationOptions {
	/**
		
		A document selector to identify the scope of the registration. If set to null
		the document selector provided on the client side will be used.
	**/
	extern public var documentSelector : haxe.extern.EitherType<nvim.type.lsp.DocumentSelector, nvim.type.lsp.Null>;

	/**
		
		List of characters that re-trigger signature help.
		
		These trigger characters are only active when signature help is already showing. All trigger characters
		are also counted as re-trigger characters.
		
	**/
	@:optional
	extern public var retriggerCharacters : Null<lua.Table<Int, String>>;

	/**
		
		List of characters that trigger signature help automatically.
	**/
	@:optional
	extern public var triggerCharacters : Null<lua.Table<Int, String>>;

	@:optional
	extern public var workDoneProgress : Null<Bool>;

}