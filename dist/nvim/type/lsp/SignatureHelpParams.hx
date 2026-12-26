package nvim.type.lsp;

/**
	Parameters for a {@link SignatureHelpRequest}.
**/
@:structInit class SignatureHelpParams {
	/**
		
		The signature help context. This is only available if the client specifies
		to send this using the client capability `textDocument.signatureHelp.contextSupport === true`
		
	**/
	@:optional
	extern public var context : Null<nvim.type.lsp.SignatureHelpContext>;

	/**
		
		The position inside the text document.
	**/
	extern public var position : nvim.type.lsp.Position;

	/**
		
		The text document.
	**/
	extern public var textDocument : nvim.type.lsp.TextDocumentIdentifier;

	/**
		
		An optional token that a server can use to report work done progress.
	**/
	@:optional
	extern public var workDoneToken : Null<nvim.type.lsp.ProgressToken>;

}