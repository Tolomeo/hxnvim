package nvim.type.lsp;

/**
	Registration options for a {@link RenameRequest}.
**/
@:structInit class RenameRegistrationOptions {
	/**
		
		A document selector to identify the scope of the registration. If set to null
		the document selector provided on the client side will be used.
	**/
	extern public var documentSelector : haxe.extern.EitherType<nvim.type.lsp.DocumentSelector, nvim.type.lsp.Null>;

	/**
		
		Renames should be checked and tested before being executed.
		
	**/
	@:optional
	extern public var prepareProvider : Null<Bool>;

	@:optional
	extern public var workDoneProgress : Null<Bool>;

}