package nvim.type.lsp;

/**
	In many cases the items of an actual completion result share the same
	value for properties like `commitCharacters` or the range of a text
	edit. A completion list can therefore define item defaults which will
	be used if a completion item itself doesn't specify the value.
	
	If a completion list specifies a default value and a completion item
	also specifies a corresponding value, the rules for combining these are
	defined by `applyKinds` (if the client supports it), defaulting to
	ApplyKind.Replace.
	
	Servers are only allowed to return default values if the client
	signals support for this via the `completionList.itemDefaults`
	capability.
	
**/
@:structInit class CompletionItemDefaults {
	/**
		
		A default commit character set.
		
	**/
	@:optional
	extern public var commitCharacters : Null<lua.Table<Int, String>>;

	/**
		
		A default data value.
		
	**/
	@:optional
	extern public var data : Null<nvim.type.lsp.LSPAny>;

	/**
		
		A default edit range.
		
	**/
	@:optional
	extern public var editRange : Null<haxe.extern.EitherType<nvim.type.lsp.EditRangeWithInsertReplace, nvim.type.lsp.Range>>;

	/**
		
		A default insert text format.
		
	**/
	@:optional
	extern public var insertTextFormat : Null<nvim.type.lsp.InsertTextFormat>;

	/**
		
		A default insert text mode.
		
	**/
	@:optional
	extern public var insertTextMode : Null<nvim.type.lsp.InsertTextMode>;

}