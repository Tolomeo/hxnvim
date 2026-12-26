package nvim.type.vim.diagnostic.opts;

@:structInit class VirtualLines {
	/**
		
		 Only show diagnostics for the current line.
		 (default: `false`)
	**/
	@:optional
	extern public var current_line : Null<Bool>;

	/**
		
		 A function that takes a diagnostic as input and returns a string or nil.
		 If the return value is nil, the diagnostic is not displayed by the handler.
		 Else the output text is used to display the diagnostic.
	**/
	@:optional
	extern public var format : Null<(diagnostic:nvim.type.vim.Diagnostic) -> Null<String>>;

	/**
		
		 Only show virtual lines for diagnostics matching the given
		 severity |diagnostic-severity|
	**/
	@:optional
	extern public var severity : Null<nvim.type.vim.diagnostic.SeverityFilter>;

}