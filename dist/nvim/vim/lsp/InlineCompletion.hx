package nvim.vim.lsp;

@:native("vim.lsp.inline_completion") extern class InlineCompletion {
	@:native("enable")
	private static function __enable(?enable:Bool, ?filter:nvim.type.vim.lsp.capability.enable.Filter):Dynamic;

	/**
		 Enables or disables inline completion for the {filter}ed scope,
		 inline completion will automatically be refreshed when you are in insert mode.
		
		 To "toggle", pass the inverse of `is_enabled()`:
		
		 ```lua
		 vim.lsp.inline_completion.enable(not vim.lsp.inline_completion.is_enabled())
		 ```
		
		@*param* `enable` — true/nil to enable, false to disable
	**/
	inline static function enable(?enable:Bool, ?filter:nvim.type.vim.lsp.capability.enable.Filter):Dynamic {
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.capability.enable.Filter> = filter;
		return __enable(enable, filter);
	}

	@:native("get")
	private static function __get(?opts:nvim.type.vim.lsp.inline_completion.get.Opts):Bool;

	/**
		 Accept the currently displayed completion candidate to the buffer.
		
		 It returns false when no candidate can be accepted,
		 so you can use the return value to implement a fallback:
		
		 ```lua
		  vim.keymap.set('i', '<Tab>', function()
		   if not vim.lsp.inline_completion.get() then
		     return '<Tab>'
		   end
		 end, { expr = true, desc = 'Accept the current inline completion' })
		 ````
		
		@*return* — `true` if a completion was applied, else `false`.
	**/
	inline static function get(?opts:nvim.type.vim.lsp.inline_completion.get.Opts):Bool {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.inline_completion.get.Opts> = opts;
		return __get(opts);
	}

	@:native("is_enabled")
	private static function __is_enabled(?filter:nvim.type.vim.lsp.capability.enable.Filter):nvim.type.False;

	/**
		 Query whether inline completion is enabled in the {filter}ed scope
	**/
	inline static function is_enabled(?filter:nvim.type.vim.lsp.capability.enable.Filter):nvim.type.False {
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.capability.enable.Filter> = filter;
		return __is_enabled(filter);
	}

	@:native("select")
	private static function __select(?opts:nvim.type.vim.lsp.inline_completion.select.Opts):Dynamic;

	/**
		 Switch between available inline completion candidates.
	**/
	inline static function select(?opts:nvim.type.vim.lsp.inline_completion.select.Opts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.inline_completion.select.Opts> = opts;
		return __select(opts);
	}

}