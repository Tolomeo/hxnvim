package nvim.type.lsp;

/**
	Options for notifications/requests for user operations on files.
	
**/
@:structInit class FileOperationOptions {
	/**
		
		The server is interested in receiving didCreateFiles notifications.
	**/
	@:optional
	extern public var didCreate : Null<nvim.type.lsp.FileOperationRegistrationOptions>;

	/**
		
		The server is interested in receiving didDeleteFiles file notifications.
	**/
	@:optional
	extern public var didDelete : Null<nvim.type.lsp.FileOperationRegistrationOptions>;

	/**
		
		The server is interested in receiving didRenameFiles notifications.
	**/
	@:optional
	extern public var didRename : Null<nvim.type.lsp.FileOperationRegistrationOptions>;

	/**
		
		The server is interested in receiving willCreateFiles requests.
	**/
	@:optional
	extern public var willCreate : Null<nvim.type.lsp.FileOperationRegistrationOptions>;

	/**
		
		The server is interested in receiving willDeleteFiles file requests.
	**/
	@:optional
	extern public var willDelete : Null<nvim.type.lsp.FileOperationRegistrationOptions>;

	/**
		
		The server is interested in receiving willRenameFiles requests.
	**/
	@:optional
	extern public var willRename : Null<nvim.type.lsp.FileOperationRegistrationOptions>;

}