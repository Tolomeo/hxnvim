package nvim.type.lsp;

/**
	Client Capabilities for a {@link SignatureHelpRequest}.
**/
@:structInit class SignatureHelpClientCapabilities {
	/**
		
		The client supports to send additional context information for a
		`textDocument/signatureHelp` request. A client that opts into
		contextSupport will also support the `retriggerCharacters` on
		`SignatureHelpOptions`.
		
	**/
	extern public var contextSupport : Null<Bool>;

	/**
		
		Whether signature help supports dynamic registration.
	**/
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		The client supports the following `SignatureInformation`
		specific properties.
	**/
	extern public var signatureInformation : Null<nvim.type.lsp.ClientSignatureInformationOptions>;

}