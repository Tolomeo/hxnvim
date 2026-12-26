package nvim.type.lsp;

/**
	The result returned from the apply workspace edit request.
	
**/
@:structInit class ApplyWorkspaceEditResult {
	/**
		
		Indicates whether the edit was applied or not.
	**/
	extern public var applied : Bool;

	/**
		
		Depending on the client's failure handling strategy `failedChange` might
		contain the index of the change that failed. This property is only available
		if the client signals a `failureHandlingStrategy` in its client capabilities.
	**/
	@:optional
	extern public var failedChange : Null<nvim.type.Uinteger>;

	/**
		
		An optional textual description for why the edit was not applied.
		This may be used by the server for diagnostic logging or to provide
		a suitable error for a request that triggered the edit.
	**/
	@:optional
	extern public var failureReason : Null<String>;

}