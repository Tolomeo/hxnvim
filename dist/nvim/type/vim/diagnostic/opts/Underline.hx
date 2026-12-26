package nvim.type.vim.diagnostic.opts;

@:structInit class Underline {
	/**
		
		 Only underline diagnostics matching the given
		 severity |diagnostic-severity|.
	**/
	@:optional
	extern public var severity : Null<nvim.type.vim.diagnostic.SeverityFilter>;

}