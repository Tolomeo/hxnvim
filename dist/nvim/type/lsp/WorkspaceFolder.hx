package nvim.type.lsp;

/**
	A workspace folder inside a client.
**/
@:structInit class WorkspaceFolder {
	/**
		
		The name of the workspace folder. Used to refer to this
		workspace folder in the user interface.
	**/
	extern public var name : String;

	/**
		
		The associated URI for this workspace folder.
	**/
	extern public var uri : nvim.type.lsp.URI;

}