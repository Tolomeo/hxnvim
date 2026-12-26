package nvim.type.lsp;

/**
	The parameters of a `workspace/didChangeWorkspaceFolders` notification.
**/
@:structInit class DidChangeWorkspaceFoldersParams {
	/**
		
		The actual workspace folder change event.
	**/
	extern public var event : nvim.type.lsp.WorkspaceFoldersChangeEvent;

}