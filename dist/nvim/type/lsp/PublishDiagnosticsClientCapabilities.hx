package nvim.type.lsp;

/**
	The publish diagnostic client capabilities.
**/
@:structInit class PublishDiagnosticsClientCapabilities {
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
		
		Whether the clients accepts diagnostics with related information.
	**/
	extern public var relatedInformation : Null<Bool>;

	/**
		
		Client supports the tag property to provide meta data about a diagnostic.
		Clients supporting tags have to handle unknown tags gracefully.
		
	**/
	extern public var tagSupport : Null<nvim.type.lsp.ClientDiagnosticsTagOptions>;

	/**
		
		Whether the client interprets the version property of the
		`textDocument/publishDiagnostics` notification's parameter.
		
	**/
	extern public var versionSupport : Null<Bool>;

}