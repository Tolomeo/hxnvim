package nvim.type.lsp;

/**
	Options for notifications/requests for user operations on files.
	
**/
@:structInit class FileOperationOptions {
	/**
		
		The server is interested in receiving didCreateFiles notifications.
	**/
	extern public var didCreate : Null<nvim.type.lsp.FileOperationRegistrationOptions>;

	/**
		
		The server is interested in receiving didDeleteFiles file notifications.
	**/
	extern public var didDelete : Null<nvim.type.lsp.FileOperationRegistrationOptions>;

	/**
		
		The server is interested in receiving didRenameFiles notifications.
	**/
	extern public var didRename : Null<nvim.type.lsp.FileOperationRegistrationOptions>;

	/**
		
		The server is interested in receiving willCreateFiles requests.
	**/
	extern public var willCreate : Null<nvim.type.lsp.FileOperationRegistrationOptions>;

	/**
		
		The server is interested in receiving willDeleteFiles file requests.
	**/
	extern public var willDelete : Null<nvim.type.lsp.FileOperationRegistrationOptions>;

	/**
		
		The server is interested in receiving willRenameFiles requests.
	**/
	extern public var willRename : Null<nvim.type.lsp.FileOperationRegistrationOptions>;

}