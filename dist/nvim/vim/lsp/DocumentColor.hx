package nvim.vim.lsp;

@:native("vim.lsp.document_color") extern class DocumentColor {
	/**
		 Select from a list of presentations for the color under the cursor.
	**/
	static function color_presentation():Dynamic;

	@:native("enable")
	private static function __enable(?enable:Bool, ?filter:nvim.type.vim.lsp.capability.enable.Filter, ?opts:nvim.type.vim.lsp.document_color.Opts):Dynamic;

	/**
		 Enables or disables document color highlighting for the {filter}ed scope.
		
		 To "toggle", pass the inverse of `is_enabled()`:
		
		 ```lua
		 vim.lsp.document_color.enable(not vim.lsp.document_color.is_enabled())
		 ```
		
		@*param* `enable` — True to enable, false to disable. (default: `true`)
	**/
	inline static function enable(?enable:Bool, ?filter:nvim.type.vim.lsp.capability.enable.Filter, ?opts:nvim.type.vim.lsp.document_color.Opts):Dynamic {
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.capability.enable.Filter> = filter;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.document_color.Opts> = opts;
		return __enable(enable, filter, opts);
	}

	@:native("is_enabled")
	private static function __is_enabled(?filter:nvim.type.vim.lsp.capability.enable.Filter):Bool;

	/**
		 Query whether document colors are enabled in the {filter}ed scope.
	**/
	inline static function is_enabled(?filter:nvim.type.vim.lsp.capability.enable.Filter):Bool {
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.capability.enable.Filter> = filter;
		return __is_enabled(filter);
	}

}