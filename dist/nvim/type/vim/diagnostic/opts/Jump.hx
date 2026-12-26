package nvim.type.vim.diagnostic.opts;

@:structInit class Jump {
	/**
		
		 Default value of the {_highest} parameter of |vim.diagnostic.jump()|.
	**/
	@:optional
	extern private var _highest : Null<Bool>;

	/**
		
		 Default value of the {on_jump} parameter of |vim.diagnostic.jump()|.
	**/
	@:optional
	extern public var on_jump : Null<(?diagnostic:nvim.type.vim.Diagnostic, bufnr:Int) -> Dynamic>;

	/**
		
		 Default value of the {severity} parameter of |vim.diagnostic.jump()|.
	**/
	@:optional
	extern public var severity : Null<nvim.type.vim.diagnostic.SeverityFilter>;

	/**
		 Default value of the {wrap} parameter of |vim.diagnostic.jump()|.
		 (default: true)
	**/
	@:optional
	extern public var wrap : Null<Bool>;

}