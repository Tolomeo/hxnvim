package nvim.type.lsp;

@:structInit class ClientSignatureInformationOptions {
	/**
		
		The client supports the `activeParameter` property on `SignatureInformation`
		literal.
		
	**/
	@:optional
	extern public var activeParameterSupport : Null<Bool>;

	/**
		
		Client supports the following content formats for the documentation
		property. The order describes the preferred format of the client.
	**/
	@:optional
	extern public var documentationFormat : Null<lua.Table<Int, nvim.type.lsp.MarkupKind>>;

	/**
		
		The client supports the `activeParameter` property on
		`SignatureHelp`/`SignatureInformation` being set to `null` to
		indicate that no parameter should be active.
		
	**/
	@:optional
	extern public var noActiveParameterSupport : Null<Bool>;

	/**
		
		Client capabilities specific to parameter information.
	**/
	@:optional
	extern public var parameterInformation : Null<nvim.type.lsp.ClientSignatureParameterInformationOptions>;

}