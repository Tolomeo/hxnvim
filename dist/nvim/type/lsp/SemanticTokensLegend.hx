package nvim.type.lsp;

@:structInit class SemanticTokensLegend {
	/**
		
		The token modifiers a server uses.
	**/
	extern public var tokenModifiers : lua.Table<Int, String>;

	/**
		
		The token types a server uses.
	**/
	extern public var tokenTypes : lua.Table<Int, String>;

}