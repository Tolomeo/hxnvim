package nvim.type.lsp;

/**
	A code action represents a change that can be performed in code, e.g. to fix a problem or
	to refactor code.
	
	A CodeAction must set either `edit` and/or a `command`. If both are supplied, the `edit` is applied first, then the `command` is executed.
**/
@:structInit class CodeAction {
	/**
		
		A command this code action executes. If a code action
		provides an edit and a command, first the edit is
		executed and then the command.
	**/
	@:optional
	extern public var command : Null<nvim.type.lsp.Command>;

	/**
		
		A data entry field that is preserved on a code action between
		a `textDocument/codeAction` and a `codeAction/resolve` request.
		
	**/
	@:optional
	extern public var data : Null<nvim.type.lsp.LSPAny>;

	/**
		
		The diagnostics that this code action resolves.
	**/
	@:optional
	extern public var diagnostics : Null<lua.Table<Int, nvim.type.lsp.Diagnostic>>;

	/**
		
		Marks that the code action cannot currently be applied.
		
		Clients should follow the following guidelines regarding disabled code actions:
		
		  - Disabled code actions are not shown in automatic [lightbulbs](https://code.visualstudio.com/docs/editor/editingevolved#_code-action)
		    code action menus.
		
		  - Disabled actions are shown as faded out in the code action menu when the user requests a more specific type
		    of code action, such as refactorings.
		
		  - If the user has a [keybinding](https://code.visualstudio.com/docs/editor/refactoring#_keybindings-for-code-actions)
		    that auto applies a code action and only disabled code actions are returned, the client should show the user an
		    error message with `reason` in the editor.
		
	**/
	@:optional
	extern public var disabled : Null<nvim.type.lsp.CodeActionDisabled>;

	/**
		
		The workspace edit this code action performs.
	**/
	@:optional
	extern public var edit : Null<nvim.type.lsp.WorkspaceEdit>;

	/**
		
		Marks this as a preferred action. Preferred actions are used by the `auto fix` command and can be targeted
		by keybindings.
		
		A quick fix should be marked preferred if it properly addresses the underlying error.
		A refactoring should be marked preferred if it is the most reasonable choice of actions to take.
		
	**/
	@:optional
	extern public var isPreferred : Null<Bool>;

	/**
		
		The kind of the code action.
		
		Used to filter code actions.
	**/
	@:optional
	extern public var kind : Null<nvim.type.lsp.CodeActionKind>;

	/**
		
		Tags for this code action.
		
	**/
	@:optional
	extern public var tags : Null<lua.Table<Int, nvim.type.lsp.CodeActionTag>>;

	/**
		
		A short, human-readable, title for this code action.
	**/
	extern public var title : String;

}