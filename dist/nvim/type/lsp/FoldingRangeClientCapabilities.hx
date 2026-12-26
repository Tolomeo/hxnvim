package nvim.type.lsp;

@:structInit class FoldingRangeClientCapabilities {
	/**
		
		Whether implementation supports dynamic registration for folding range
		providers. If this is set to `true` the client supports the new
		`FoldingRangeRegistrationOptions` return value for the corresponding
		server capability as well.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		Specific options for the folding range.
		
	**/
	@:optional
	extern public var foldingRange : Null<nvim.type.lsp.ClientFoldingRangeOptions>;

	/**
		
		Specific options for the folding range kind.
		
	**/
	@:optional
	extern public var foldingRangeKind : Null<nvim.type.lsp.ClientFoldingRangeKindOptions>;

	/**
		
		If set, the client signals that it only supports folding complete lines.
		If set, client will ignore specified `startCharacter` and `endCharacter`
		properties in a FoldingRange.
	**/
	@:optional
	extern public var lineFoldingOnly : Null<Bool>;

	/**
		
		The maximum number of folding ranges that the client prefers to receive
		per document. The value serves as a hint, servers are free to follow the
		limit.
	**/
	@:optional
	extern public var rangeLimit : Null<nvim.type.Uinteger>;

}