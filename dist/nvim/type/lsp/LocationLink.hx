package nvim.type.lsp;

/**
	Represents the connection of two locations. Provides additional metadata over normal {@link Location locations},
	including an origin range.
**/
@:structInit class LocationLink {
	/**
		
		Span of the origin of this link.
		
		Used as the underlined span for mouse interaction. Defaults to the word range at
		the definition position.
	**/
	@:optional
	extern public var originSelectionRange : Null<nvim.type.lsp.Range>;

	/**
		
		The full target range of this link. If the target for example is a symbol then target range is the
		range enclosing this symbol not including leading/trailing whitespace but everything else
		like comments. This information is typically used to highlight the range in the editor.
	**/
	extern public var targetRange : nvim.type.lsp.Range;

	/**
		
		The range that should be selected and revealed when this link is being followed, e.g the name of a function.
		Must be contained by the `targetRange`. See also `DocumentSymbol#range`
	**/
	extern public var targetSelectionRange : nvim.type.lsp.Range;

	/**
		
		The target resource identifier of this link.
	**/
	extern public var targetUri : nvim.type.lsp.DocumentUri;

}