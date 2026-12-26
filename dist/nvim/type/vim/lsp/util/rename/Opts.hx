package nvim.type.vim.lsp.util.rename;

@:structInit class Opts {
	@:optional
	extern public var ignoreIfExists : Null<Bool>;

	/**
		 @inlinedoc
	**/
	@:optional
	extern public var overwrite : Null<Bool>;

}