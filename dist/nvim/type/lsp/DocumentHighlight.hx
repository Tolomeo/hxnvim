package nvim.type.lsp;

/**
	A document highlight is a range inside a text document which deserves
	special attention. Usually a document highlight is visualized by changing
	the background color of its range.
**/
@:structInit class DocumentHighlight {
	/**
		
		The highlight kind, default is {@link DocumentHighlightKind.Text text}.
	**/
	@:optional
	extern public var kind : Null<nvim.type.lsp.DocumentHighlightKind>;

	/**
		
		The range this highlight applies to.
	**/
	extern public var range : nvim.type.lsp.Range;

}