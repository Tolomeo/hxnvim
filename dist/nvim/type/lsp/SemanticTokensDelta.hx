package nvim.type.lsp;

@:structInit class SemanticTokensDelta {
	/**
		
		The semantic token edits to transform a previous result into a new result.
	**/
	extern public var edits : lua.Table<Int, nvim.type.lsp.SemanticTokensEdit>;

	@:optional
	extern public var resultId : Null<String>;

}