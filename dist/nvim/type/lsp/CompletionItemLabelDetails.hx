package nvim.type.lsp;

/**
	Additional details for a completion item label.
	
**/
@:structInit class CompletionItemLabelDetails {
	/**
		
		An optional string which is rendered less prominently after {@link CompletionItem.detail}. Should be used
		for fully qualified names and file paths.
	**/
	@:optional
	extern public var description : Null<String>;

	/**
		
		An optional string which is rendered less prominently directly after {@link CompletionItem.label label},
		without any spacing. Should be used for function signatures and type annotations.
	**/
	@:optional
	extern public var detail : Null<String>;

}