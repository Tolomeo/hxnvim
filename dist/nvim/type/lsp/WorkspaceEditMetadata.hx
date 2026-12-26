package nvim.type.lsp;

/**
	Additional data about a workspace edit.
	
**/
@:structInit class WorkspaceEditMetadata {
	/**
		
		Signal to the editor that this edit is a refactoring.
	**/
	@:optional
	extern public var isRefactoring : Null<Bool>;

}