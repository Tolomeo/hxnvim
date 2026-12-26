package nvim.type.lsp;

/**
	The parameters passed via an apply workspace edit request.
**/
@:structInit class ApplyWorkspaceEditParams {
	/**
		
		The edits to apply.
	**/
	extern public var edit : nvim.type.lsp.WorkspaceEdit;

	/**
		
		An optional label of the workspace edit. This label is
		presented in the user interface for example on an undo
		stack to undo the workspace edit.
	**/
	@:optional
	extern public var label : Null<String>;

	/**
		
		Additional data about the edit.
		
	**/
	@:optional
	extern public var metadata : Null<nvim.type.lsp.WorkspaceEditMetadata>;

}