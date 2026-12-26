package nvim.type.vim.lsp.completion.get;

/**
	 @inlinedoc
**/
@:structInit class Opts {
	/**
		Completion context. Defaults to a trigger kind of `invoked`.
	**/
	@:optional
	extern public var ctx : Null<nvim.type.lsp.CompletionContext>;

}