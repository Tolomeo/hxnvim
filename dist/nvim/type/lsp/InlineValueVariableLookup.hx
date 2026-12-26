package nvim.type.lsp;

/**
	Provide inline value through a variable lookup.
	If only a range is specified, the variable name will be extracted from the underlying document.
	An optional variable name can be used to override the extracted name.
	
**/
@:structInit class InlineValueVariableLookup {
	/**
		
		How to perform the lookup.
	**/
	extern public var caseSensitiveLookup : Bool;

	/**
		
		The document range for which the inline value applies.
		The range is used to extract the variable name from the underlying document.
	**/
	extern public var range : nvim.type.lsp.Range;

	/**
		
		If specified the name of the variable to look up.
	**/
	@:optional
	extern public var variableName : Null<String>;

}