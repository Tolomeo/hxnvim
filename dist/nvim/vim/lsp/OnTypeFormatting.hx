package nvim.vim.lsp;

@:native("vim.lsp.on_type_formatting") extern class OnTypeFormatting {
	@:native("enable")
	private static function __enable(?enable:Bool, ?filter:nvim.type.vim.lsp.on_type_formatting.enable.Filter):Dynamic;

	/**
		 Enables/disables on-type formatting globally or for the {filter}ed scope. The following are some
		 practical usage examples:
		
		 ```lua
		 -- Enable for all clients
		 vim.lsp.on_type_formatting.enable()
		
		 -- Enable for a specific client
		 vim.api.nvim_create_autocmd('LspAttach', {
		   callback = function(ev)
		     local client_id = ev.data.client_id
		     local client = assert(vim.lsp.get_client_by_id(client_id))
		     if client.name == 'rust-analyzer' then
		       vim.lsp.on_type_formatting.enable(true, { client_id = client_id })
		     end
		   end,
		 })
		 ```
		
		@*param* `enable` — true/nil to enable, false to disable.
	**/
	inline static function enable(?enable:Bool, ?filter:nvim.type.vim.lsp.on_type_formatting.enable.Filter):Dynamic {
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.on_type_formatting.enable.Filter> = filter;
		return __enable(enable, filter);
	}

}