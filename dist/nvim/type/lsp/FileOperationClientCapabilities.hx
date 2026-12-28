package nvim.type.lsp;

/**
	Capabilities relating to events from file operations by the user in the client.
	
	These events do not come from the file system, they come from user operations
	like renaming a file in the UI.
	
**/
@:structInit class FileOperationClientCapabilities {
	/**
		
		The client has support for sending didCreateFiles notifications.
	**/
	extern public var didCreate : Null<Bool>;

	/**
		
		The client has support for sending didDeleteFiles notifications.
	**/
	extern public var didDelete : Null<Bool>;

	/**
		
		The client has support for sending didRenameFiles notifications.
	**/
	extern public var didRename : Null<Bool>;

	/**
		
		Whether the client supports dynamic registration for file requests/notifications.
	**/
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		The client has support for sending willCreateFiles requests.
	**/
	extern public var willCreate : Null<Bool>;

	/**
		
		The client has support for sending willDeleteFiles requests.
	**/
	extern public var willDelete : Null<Bool>;

	/**
		
		The client has support for sending willRenameFiles requests.
	**/
	extern public var willRename : Null<Bool>;

}