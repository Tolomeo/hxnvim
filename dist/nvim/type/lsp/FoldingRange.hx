package nvim.type.lsp;

/**
	Represents a folding range. To be valid, start and end line must be bigger than zero and smaller
	than the number of lines in the document. Clients are free to ignore invalid ranges.
**/
@:structInit class FoldingRange {
	/**
		
		The text that the client should show when the specified range is
		collapsed. If not defined or not supported by the client, a default
		will be chosen by the client.
		
	**/
	@:optional
	extern public var collapsedText : Null<String>;

	/**
		
		The zero-based character offset before the folded range ends. If not defined, defaults to the length of the end line.
	**/
	@:optional
	extern public var endCharacter : Null<nvim.type.Uinteger>;

	/**
		
		The zero-based end line of the range to fold. The folded area ends with the line's last character.
		To be valid, the end must be zero or larger and smaller than the number of lines in the document.
	**/
	extern public var endLine : nvim.type.Uinteger;

	/**
		
		Describes the kind of the folding range such as 'comment' or 'region'. The kind
		is used to categorize folding ranges and used by commands like 'Fold all comments'.
		See {@link FoldingRangeKind} for an enumeration of standardized kinds.
	**/
	@:optional
	extern public var kind : Null<nvim.type.lsp.FoldingRangeKind>;

	/**
		
		The zero-based character offset from where the folded range starts. If not defined, defaults to the length of the start line.
	**/
	@:optional
	extern public var startCharacter : Null<nvim.type.Uinteger>;

	/**
		
		The zero-based start line of the range to fold. The folded area starts after the line's last character.
		To be valid, the end must be zero or larger and smaller than the number of lines in the document.
	**/
	extern public var startLine : nvim.type.Uinteger;

}