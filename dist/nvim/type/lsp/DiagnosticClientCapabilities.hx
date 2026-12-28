package nvim.type.lsp;

/**
	Client capabilities specific to diagnostic pull requests.
	
**/
@:structInit class DiagnosticClientCapabilities {
	/**
		
		Client supports a codeDescription property
		
	**/
	extern public var codeDescriptionSupport : Null<Bool>;

	/**
		
		Whether code action supports the `data` property which is
		preserved between a `textDocument/publishDiagnostics` and
		`textDocument/codeAction` request.
		
	**/
	extern public var dataSupport : Null<Bool>;

	/**
		
		Whether implementation supports dynamic registration. If this is set to `true`
		the client supports the new `(TextDocumentRegistrationOptions & StaticRegistrationOptions)`
		return value for the corresponding server capability as well.
	**/
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		Whether the clients supports related documents for document diagnostic pulls.
	**/
	extern public var relatedDocumentSupport : Null<Bool>;

	/**
		
		Whether the clients accepts diagnostics with related information.
	**/
	extern public var relatedInformation : Null<Bool>;

	/**
		
		Client supports the tag property to provide meta data about a diagnostic.
		Clients supporting tags have to handle unknown tags gracefully.
		
	**/
	extern public var tagSupport : Null<nvim.type.lsp.ClientDiagnosticsTagOptions>;

}