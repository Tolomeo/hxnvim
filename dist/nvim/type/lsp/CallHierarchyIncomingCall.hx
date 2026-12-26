package nvim.type.lsp;

/**
	Represents an incoming call, e.g. a caller of a method or constructor.
	
**/
@:structInit class CallHierarchyIncomingCall {
	/**
		
		The item that makes the call.
	**/
	extern public var from : nvim.type.lsp.CallHierarchyItem;

	/**
		
		The ranges at which the calls appear. This is relative to the caller
		denoted by {@link CallHierarchyIncomingCall.from `this.from`}.
	**/
	extern public var fromRanges : lua.Table<Int, nvim.type.lsp.Range>;

}