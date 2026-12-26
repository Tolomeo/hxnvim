package nvim.type.lsp;

/**
	The publish diagnostic client capabilities.
**/
@:structInit class PublishDiagnosticsClientCapabilities {
	/**
		
		Client supports a codeDescription property
		
	**/
	@:optional
	extern public var codeDescriptionSupport : Null<Bool>;

	/**
		
		Whether code action supports the `data` property which is
		preserved between a `textDocument/publishDiagnostics` and
		`textDocument/codeAction` request.
		
	**/
	@:optional
	extern public var dataSupport : Null<Bool>;

	/**
		
		Whether the clients accepts diagnostics with related information.
	**/
	@:optional
	extern public var relatedInformation : Null<Bool>;

	/**
		
		Client supports the tag property to provide meta data about a diagnostic.
		Clients supporting tags have to handle unknown tags gracefully.
		
	**/
	@:optional
	extern public var tagSupport : Null<nvim.type.lsp.ClientDiagnosticsTagOptions>;

	/**
		
		Whether the client interprets the version property of the
		`textDocument/publishDiagnostics` notification's parameter.
		
	**/
	@:optional
	extern public var versionSupport : Null<Bool>;

}