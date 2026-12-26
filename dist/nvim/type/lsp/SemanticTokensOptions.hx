package nvim.type.lsp;

@:structInit class SemanticTokensOptions {
	/**
		
		Server supports providing semantic tokens for a full document.
	**/
	@:optional
	extern public var full : Null<haxe.extern.EitherType<Bool, nvim.type.lsp.SemanticTokensFullDelta>>;

	/**
		
		The legend used by the server
	**/
	extern public var legend : nvim.type.lsp.SemanticTokensLegend;

	/**
		
		Server supports providing semantic tokens for a specific range
		of a document.
	**/
	@:optional
	extern public var range : Null<haxe.extern.EitherType<Bool, nvim.type.lsp._anonym1.Range>>;

	@:optional
	extern public var workDoneProgress : Null<Bool>;

}