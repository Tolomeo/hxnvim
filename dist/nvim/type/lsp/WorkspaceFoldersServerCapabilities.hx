package nvim.type.lsp;

@:structInit class WorkspaceFoldersServerCapabilities {
	/**
		
		Whether the server wants to receive workspace folder
		change notifications.
		
		If a string is provided the string is treated as an ID
		under which the notification is registered on the client
		side. The ID can be used to unregister for these events
		using the `client/unregisterCapability` request.
	**/
	@:optional
	extern public var changeNotifications : Null<haxe.extern.EitherType<Bool, String>>;

	/**
		
		The server has support for workspace folders
	**/
	@:optional
	extern public var supported : Null<Bool>;

}