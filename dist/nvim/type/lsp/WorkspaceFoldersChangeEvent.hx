package nvim.type.lsp;

/**
	The workspace folder change event.
**/
@:structInit class WorkspaceFoldersChangeEvent {
	/**
		
		The array of added workspace folders
	**/
	extern public var added : lua.Table<Int, nvim.type.lsp.WorkspaceFolder>;

	/**
		
		The array of the removed workspace folders
	**/
	extern public var removed : lua.Table<Int, nvim.type.lsp.WorkspaceFolder>;

}