package nvim.type.lsp;

/**
	Provide an inline value through an expression evaluation.
	If only a range is specified, the expression will be extracted from the underlying document.
	An optional expression can be used to override the extracted expression.
	
**/
@:structInit class InlineValueEvaluatableExpression {
	/**
		
		If specified the expression overrides the extracted expression.
	**/
	@:optional
	extern public var expression : Null<String>;

	/**
		
		The document range for which the inline value applies.
		The range is used to extract the evaluatable expression from the underlying document.
	**/
	extern public var range : nvim.type.lsp.Range;

}