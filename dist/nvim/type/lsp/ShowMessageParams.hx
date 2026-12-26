package nvim.type.lsp;

/**
	The parameters of a notification message.
**/
@:structInit class ShowMessageParams {
	/**
		
		The actual message.
	**/
	extern public var message : String;

	/**
		
		The message type. See {@link MessageType}
	**/
	extern public var type : nvim.type.lsp.MessageType;

}