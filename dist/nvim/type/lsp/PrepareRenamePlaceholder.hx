package nvim.type.lsp;

@:structInit class PrepareRenamePlaceholder {
	extern public var placeholder : String;

	extern public var range : nvim.type.lsp.Range;

}