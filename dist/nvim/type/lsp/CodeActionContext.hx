package nvim.type.lsp;

/**
	Contains additional diagnostic information about the context in which
	a {@link CodeActionProvider.provideCodeActions code action} is run.
**/
@:structInit class CodeActionContext {
	/**
		
		An array of diagnostics known on the client side overlapping the range provided to the
		`textDocument/codeAction` request. They are provided so that the server knows which
		errors are currently presented to the user for the given range. There is no guarantee
		that these accurately reflect the error state of the resource. The primary parameter
		to compute code actions is the provided range.
	**/
	extern public var diagnostics : lua.Table<Int, nvim.type.lsp.Diagnostic>;

	/**
		
		Requested kind of actions to return.
		
		Actions not of this kind are filtered out by the client before being shown. So servers
		can omit computing them.
	**/
	@:optional
	extern public var only : Null<lua.Table<Int, nvim.type.lsp.CodeActionKind>>;

	/**
		
		The reason why code actions were requested.
		
	**/
	@:optional
	extern public var triggerKind : Null<nvim.type.lsp.CodeActionTriggerKind>;

}