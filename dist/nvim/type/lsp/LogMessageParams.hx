package nvim.type.lsp;

/**
	The log message parameters.
**/
@:structInit class LogMessageParams {
	/**
		
		The actual message.
	**/
	extern public var message : String;

	/**
		
		The message type. See {@link MessageType}
	**/
	extern public var type : nvim.type.lsp.MessageType;

}