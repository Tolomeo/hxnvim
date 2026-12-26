package nvim.type.lsp;

/**
	Defines workspace specific capabilities of the server.
	
**/
@:structInit class WorkspaceOptions {
	/**
		
		The server is interested in notifications/requests for operations on files.
		
	**/
	@:optional
	extern public var fileOperations : Null<nvim.type.lsp.FileOperationOptions>;

	/**
		
		The server supports the `workspace/textDocumentContent` request.
		
	**/
	@:optional
	extern public var textDocumentContent : Null<haxe.extern.EitherType<nvim.type.lsp.TextDocumentContentOptions, nvim.type.lsp.TextDocumentContentRegistrationOptions>>;

	/**
		
		The server supports workspace folder.
		
	**/
	@:optional
	extern public var workspaceFolders : Null<nvim.type.lsp.WorkspaceFoldersServerCapabilities>;

}