package nvim.type.lsp;

/**
	The parameter of a `callHierarchy/incomingCalls` request.
	
**/
@:structInit class CallHierarchyIncomingCallsParams {
	extern public var item : nvim.type.lsp.CallHierarchyItem;

	/**
		
		An optional token that a server can use to report partial results (e.g. streaming) to
		the client.
	**/
	@:optional
	extern public var partialResultToken : Null<nvim.type.lsp.ProgressToken>;

	/**
		
		An optional token that a server can use to report work done progress.
	**/
	@:optional
	extern public var workDoneToken : Null<nvim.type.lsp.ProgressToken>;

}