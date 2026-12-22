package nvim.vim.lsp;

@:native("vim.lsp.linked_editing_range") extern class LinkedEditingRange {
	@:native("enable")
	private static function __enable(?enable:Bool, ?filter:nvim.type.vim.lsp.linked_editing_range.enable.Filter):Dynamic;

	/**
		 Enable or disable a linked editing session globally or for a specific client. The following is a
		 practical usage example:
		
		 ```lua
		 vim.lsp.start({
		   name = 'html',
		   cmd = '…',
		   on_attach = function(client)
		     vim.lsp.linked_editing_range.enable(true, { client_id = client.id })
		   end,
		 })
		 ```
		
		@*param* `enable` — `true` or `nil` to enable, `false` to disable.
	**/
	inline static function enable(?enable:Bool, ?filter:nvim.type.vim.lsp.linked_editing_range.enable.Filter):Dynamic {
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.linked_editing_range.enable.Filter> = filter;
		return __enable(enable, filter);
	}

}