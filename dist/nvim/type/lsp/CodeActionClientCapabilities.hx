package nvim.type.lsp;

/**
	The Client Capabilities of a {@link CodeActionRequest}.
**/
@:structInit class CodeActionClientCapabilities {
	/**
		
		The client support code action literals of type `CodeAction` as a valid
		response of the `textDocument/codeAction` request. If the property is not
		set the request can only return `Command` literals.
		
	**/
	@:optional
	extern public var codeActionLiteralSupport : Null<nvim.type.lsp.ClientCodeActionLiteralOptions>;

	/**
		
		Whether code action supports the `data` property which is
		preserved between a `textDocument/codeAction` and a
		`codeAction/resolve` request.
		
	**/
	@:optional
	extern public var dataSupport : Null<Bool>;

	/**
		
		Whether code action supports the `disabled` property.
		
	**/
	@:optional
	extern public var disabledSupport : Null<Bool>;

	/**
		
		Whether the client supports documentation for a class of
		code actions.
		
	**/
	@:optional
	extern public var documentationSupport : Null<Bool>;

	/**
		
		Whether code action supports dynamic registration.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		Whether the client honors the change annotations in
		text edits and resource operations returned via the
		`CodeAction#edit` property by for example presenting
		the workspace edit in the user interface and asking
		for confirmation.
		
	**/
	@:optional
	extern public var honorsChangeAnnotations : Null<Bool>;

	/**
		
		Whether code action supports the `isPreferred` property.
		
	**/
	@:optional
	extern public var isPreferredSupport : Null<Bool>;

	/**
		
		Whether the client supports resolving additional code action
		properties via a separate `codeAction/resolve` request.
		
	**/
	@:optional
	extern public var resolveSupport : Null<nvim.type.lsp.ClientCodeActionResolveOptions>;

	/**
		
		Client supports the tag property on a code action. Clients
		supporting tags have to handle unknown tags gracefully.
		
	**/
	@:optional
	extern public var tagSupport : Null<nvim.type.lsp.CodeActionTagOptions>;

}