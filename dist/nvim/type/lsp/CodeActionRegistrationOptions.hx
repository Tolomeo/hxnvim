package nvim.type.lsp;

/**
	Registration options for a {@link CodeActionRequest}.
**/
@:structInit class CodeActionRegistrationOptions {
	/**
		
		CodeActionKinds that this server may return.
		
		The list of kinds may be generic, such as `CodeActionKind.Refactor`, or the server
		may list out every specific kind they provide.
	**/
	@:optional
	extern public var codeActionKinds : Null<lua.Table<Int, nvim.type.lsp.CodeActionKind>>;

	/**
		
		A document selector to identify the scope of the registration. If set to null
		the document selector provided on the client side will be used.
	**/
	extern public var documentSelector : haxe.extern.EitherType<nvim.type.lsp.DocumentSelector, nvim.type.lsp.Null>;

	/**
		
		Static documentation for a class of code actions.
		
		Documentation from the provider should be shown in the code actions menu if either:
		
		- Code actions of `kind` are requested by the editor. In this case, the editor will show the documentation that
		  most closely matches the requested code action kind. For example, if a provider has documentation for
		  both `Refactor` and `RefactorExtract`, when the user requests code actions for `RefactorExtract`,
		  the editor will use the documentation for `RefactorExtract` instead of the documentation for `Refactor`.
		
		- Any code actions of `kind` are returned by the provider.
		
		At most one documentation entry should be shown per provider.
		
	**/
	@:optional
	extern public var documentation : Null<lua.Table<Int, nvim.type.lsp.CodeActionKindDocumentation>>;

	/**
		
		The server provides support to resolve additional
		information for a code action.
		
	**/
	@:optional
	extern public var resolveProvider : Null<Bool>;

	@:optional
	extern public var workDoneProgress : Null<Bool>;

}