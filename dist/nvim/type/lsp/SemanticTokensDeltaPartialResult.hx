package nvim.type.lsp;

@:structInit class SemanticTokensDeltaPartialResult {
	extern public var edits : lua.Table<Int, nvim.type.lsp.SemanticTokensEdit>;

}