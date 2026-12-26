package nvim.type.vim.lsp.buf.code_action;

/**
	 Corresponds to `lsp.CodeActionContext`, but all fields are optional:
**/
@:structInit class Context {
	/**
		 @inlinedoc
		
		 Inferred from the current position if not provided.
	**/
	@:optional
	extern public var diagnostics : Null<lua.Table<Int, nvim.type.lsp.Diagnostic>>;

	/**
		
		 `CodeActionKind`s used to filter the code actions. Most servers support values like "refactor" or "quickfix".
	**/
	@:optional
	extern public var only : Null<lua.Table<Int, nvim.type.lsp.CodeActionKind>>;

	/**
		
		 Why code actions were requested.
	**/
	@:optional
	extern public var triggerKind : Null<nvim.type.lsp.CodeActionTriggerKind>;

}