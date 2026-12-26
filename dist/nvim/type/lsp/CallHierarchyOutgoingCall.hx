package nvim.type.lsp;

/**
	Represents an outgoing call, e.g. calling a getter from a method or a method from a constructor etc.
	
**/
@:structInit class CallHierarchyOutgoingCall {
	/**
		
		The range at which this item is called. This is the range relative to the caller, e.g the item
		passed to {@link CallHierarchyItemProvider.provideCallHierarchyOutgoingCalls `provideCallHierarchyOutgoingCalls`}
		and not {@link CallHierarchyOutgoingCall.to `this.to`}.
	**/
	extern public var fromRanges : lua.Table<Int, nvim.type.lsp.Range>;

	/**
		
		The item that is called.
	**/
	extern public var to : nvim.type.lsp.CallHierarchyItem;

}