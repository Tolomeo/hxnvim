package nvim.type.lsp;

/**
	Show message request client capabilities
**/
@:structInit class ShowMessageRequestClientCapabilities {
	/**
		
		Capabilities specific to the `MessageActionItem` type.
	**/
	@:optional
	extern public var messageActionItem : Null<nvim.type.lsp.ClientShowMessageActionItemOptions>;

}