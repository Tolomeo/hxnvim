package nvim.type.vim.diagnostic.opts;

@:structInit class Signs {
	/**
		
		 A table mapping |diagnostic-severity| to the highlight group used for the
		 whole line the sign is placed in.
	**/
	@:optional
	extern public var linehl : Null<lua.Table<nvim.type.vim.diagnostic.Severity, String>>;

	/**
		
		 A table mapping |diagnostic-severity| to the highlight group used for the
		 line number where the sign is placed.
	**/
	@:optional
	extern public var numhl : Null<lua.Table<nvim.type.vim.diagnostic.Severity, String>>;

	/**
		
		 Base priority to use for signs. When {severity_sort} is used, the priority
		 of a sign is adjusted based on its severity.
		 Otherwise, all signs use the same priority.
		 (default: `10`)
	**/
	@:optional
	extern public var priority : Null<Int>;

	/**
		
		 Only show signs for diagnostics matching the given
		 severity |diagnostic-severity|
	**/
	@:optional
	extern public var severity : Null<nvim.type.vim.diagnostic.SeverityFilter>;

	/**
		
		 A table mapping |diagnostic-severity| to the sign text to display in the
		 sign column and statusline. The default is to use `"E"`, `"W"`, `"I"`, and `"H"`
		 for errors, warnings, information, and hints, respectively. Example:
		 ```lua
		 vim.diagnostic.config({
		   signs = { text = { [vim.diagnostic.severity.ERROR] = 'E', ... } }
		 })
		 ```
	**/
	@:optional
	extern public var text : Null<lua.Table<nvim.type.vim.diagnostic.Severity, String>>;

}