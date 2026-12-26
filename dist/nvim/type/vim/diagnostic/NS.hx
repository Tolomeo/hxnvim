package nvim.type.vim.diagnostic;

@:structInit class NS {
	@:optional
	extern public var disabled : Null<Bool>;

	extern public var name : String;

	/**
		 Many of the configuration options below accept one of the following:
		 - `false`: Disable this feature
		 - `true`: Enable this feature, use default settings.
		 - `table`: Enable this feature with overrides. Use an empty table to use default values.
		 - `function`: Function with signature (namespace, bufnr) that returns any of the above.
	**/
	extern public var opts : nvim.type.vim.diagnostic.Opts;

	extern public var user_data : lua.Table.AnyTable;

}