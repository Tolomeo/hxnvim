package nvim.type.lsp;

/**
	Represents programming constructs like functions or constructors in the context
	of call hierarchy.
	
**/
@:structInit class CallHierarchyItem {
	/**
		
		A data entry field that is preserved between a call hierarchy prepare and
		incoming calls or outgoing calls requests.
	**/
	@:optional
	extern public var data : Null<nvim.type.lsp.LSPAny>;

	/**
		
		More detail for this item, e.g. the signature of a function.
	**/
	@:optional
	extern public var detail : Null<String>;

	/**
		
		The kind of this item.
	**/
	extern public var kind : nvim.type.lsp.SymbolKind;

	/**
		
		The name of this item.
	**/
	extern public var name : String;

	/**
		
		The range enclosing this symbol not including leading/trailing whitespace but everything else, e.g. comments and code.
	**/
	extern public var range : nvim.type.lsp.Range;

	/**
		
		The range that should be selected and revealed when this symbol is being picked, e.g. the name of a function.
		Must be contained by the {@link CallHierarchyItem.range `range`}.
	**/
	extern public var selectionRange : nvim.type.lsp.Range;

	/**
		
		Tags for this item.
	**/
	@:optional
	extern public var tags : Null<lua.Table<Int, nvim.type.lsp.SymbolTag>>;

	/**
		
		The resource identifier of this item.
	**/
	extern public var uri : nvim.type.lsp.DocumentUri;

}