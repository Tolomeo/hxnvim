package nvim.type.lsp;

@:structInit class ShowMessageRequestParams {
	/**
		
		The message action items to present.
	**/
	@:optional
	extern public var actions : Null<lua.Table<Int, nvim.type.lsp.MessageActionItem>>;

	/**
		
		The actual message.
	**/
	extern public var message : String;

	/**
		
		The message type. See {@link MessageType}
	**/
	extern public var type : nvim.type.lsp.MessageType;

}