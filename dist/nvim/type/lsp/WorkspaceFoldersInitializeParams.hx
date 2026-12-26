package nvim.type.lsp;

@:structInit class WorkspaceFoldersInitializeParams {
	/**
		
		The workspace folders configured in the client when the server starts.
		
		This property is only available if the client supports workspace folders.
		It can be `null` if the client supports workspace folders but none are
		configured.
		
	**/
	@:optional
	extern public var workspaceFolders : Null<haxe.extern.EitherType<lua.Table<Int, nvim.type.lsp.WorkspaceFolder>, nvim.type.lsp.Null>>;

}