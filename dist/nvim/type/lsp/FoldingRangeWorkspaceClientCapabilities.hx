package nvim.type.lsp;

/**
	Client workspace capabilities specific to folding ranges
	
**/
@:structInit class FoldingRangeWorkspaceClientCapabilities {
	/**
		
		Whether the client implementation supports a refresh request sent from the
		server to the client.
		
		Note that this event is global and will force the client to refresh all
		folding ranges currently shown. It should be used with absolute care and is
		useful for situation where a server for example detects a project wide
		change that requires such a calculation.
		
	**/
	@:optional
	extern public var refreshSupport : Null<Bool>;

}