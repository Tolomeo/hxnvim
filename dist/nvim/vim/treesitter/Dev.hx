package nvim.vim.treesitter;

@:native("vim.treesitter.dev") extern class Dev {
	@:native("edit_query")
	private static function __edit_query(?lang:String):nvim.helper.Multireturn<Null<Bool>, Null<String>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 @nodoc
		
		@*param* `lang` — language to open the query editor for.
		
		@*return* — `true` on success, `nil` on failure
		
		@*return* `error` — message, if applicable
	**/
	inline static function edit_query(?lang:String):nvim.helper.Multireturn.Return2<Null<Bool>, Null<String>> {
		return __edit_query(lang);
	}

	@:native("inspect_tree")
	private static function __inspect_tree(?opts:nvim.type.vim.treesitter.dev.inspect_tree.Opts):Dynamic;

	/**
		 @nodoc
	**/
	inline static function inspect_tree(?opts:nvim.type.vim.treesitter.dev.inspect_tree.Opts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.dev.inspect_tree.Opts> = opts;
		return __inspect_tree(opts);
	}

}