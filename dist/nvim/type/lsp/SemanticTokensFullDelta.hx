package nvim.type.lsp;

/**
	Semantic tokens options to support deltas for full documents
	
**/
@:structInit class SemanticTokensFullDelta {
	/**
		
		The server supports deltas for full documents.
	**/
	extern public var delta : Null<Bool>;

}