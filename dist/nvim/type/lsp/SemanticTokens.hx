package nvim.type.lsp;

@:structInit class SemanticTokens {
	/**
		
		The actual tokens.
	**/
	extern public var data : lua.Table<Int, nvim.type.Uinteger>;

	/**
		
		An optional result id. If provided and clients support delta updating
		the client will include the result id in the next semantic token request.
		A server can then instead of computing all semantic tokens again simply
		send a delta.
	**/
	@:optional
	extern public var resultId : Null<String>;

}