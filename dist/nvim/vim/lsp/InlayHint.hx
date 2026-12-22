package nvim.vim.lsp;

@:native("vim.lsp.inlay_hint") extern class InlayHint {
	@:native("enable")
	private static function __enable(?enable:Null<Bool>, ?filter:nvim.type.vim.lsp.inlay_hint.enable.Filter):Dynamic;

	/**
		 Enables or disables inlay hints for the {filter}ed scope.
		
		 To "toggle", pass the inverse of `is_enabled()`:
		
		 ```lua
		 vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
		 ```
		
		@*param* `enable` — true/nil to enable, false to disable
		
		 @since 12
	**/
	inline static function enable(?enable:Null<Bool>, ?filter:nvim.type.vim.lsp.inlay_hint.enable.Filter):Dynamic {
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.inlay_hint.enable.Filter> = filter;
		return __enable(enable, filter);
	}

	@:native("get")
	private static function __get(?filter:nvim.type.vim.lsp.inlay_hint.get.Filter):lua.Table<Int, nvim.type.vim.lsp.inlay_hint.get.Ret>;

	/**
		 Get the list of inlay hints, (optionally) restricted by buffer or range.
		
		 Example usage:
		
		 ```lua
		 local hint = vim.lsp.inlay_hint.get({ bufnr = 0 })[1] -- 0 for current buffer
		
		 local client = vim.lsp.get_client_by_id(hint.client_id)
		 local resp = client:request_sync('inlayHint/resolve', hint.inlay_hint, 100, 0)
		 local resolved_hint = assert(resp and resp.result, resp.err)
		 vim.lsp.util.apply_text_edits(resolved_hint.textEdits, 0, client.encoding)
		
		 location = resolved_hint.label[1].location
		 client:request('textDocument/hover', {
		   textDocument = { uri = location.uri },
		   position = location.range.start,
		 })
		 ```
		
		 @since 12
	**/
	inline static function get(?filter:nvim.type.vim.lsp.inlay_hint.get.Filter):lua.Table<Int, nvim.type.vim.lsp.inlay_hint.get.Ret> {
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.inlay_hint.get.Filter> = filter;
		return __get(filter);
	}

	@:native("is_enabled")
	private static function __is_enabled(?filter:nvim.type.vim.lsp.inlay_hint.enable.Filter):Bool;

	/**
		 Query whether inlay hint is enabled in the {filter}ed scope
		 @since 12
	**/
	inline static function is_enabled(?filter:nvim.type.vim.lsp.inlay_hint.enable.Filter):Bool {
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.inlay_hint.enable.Filter> = filter;
		return __is_enabled(filter);
	}

	@:native("on_inlayhint")
	private static function __on_inlayhint(err:Any, ?result:lua.Table<Int, nvim.type.lsp.InlayHint>, ctx:nvim.type.lsp.HandlerContext):Dynamic;

	/**
		 |lsp-handler| for the method `textDocument/inlayHint`
		 Store hints for a specific buffer and client
	**/
	inline static private function on_inlayhint(err:Any, ?result:Array<nvim.type.lsp.InlayHint>, ctx:nvim.type.lsp.HandlerContext):Dynamic {
		final result:nvim.helper.Native.LuaArray<nvim.type.lsp.InlayHint> = result;
		final ctx:nvim.helper.Native.LuaObject<nvim.type.lsp.HandlerContext> = ctx;
		return __on_inlayhint(err, result, ctx);
	}

	@:native("on_refresh")
	private static function __on_refresh(err:Any, _:Any, ctx:nvim.type.lsp.HandlerContext):nvim.type.vim.NIL;

	/**
		 |lsp-handler| for the method `workspace/inlayHint/refresh`
	**/
	inline static private function on_refresh(err:Any, _:Any, ctx:nvim.type.lsp.HandlerContext):nvim.type.vim.NIL {
		final ctx:nvim.helper.Native.LuaObject<nvim.type.lsp.HandlerContext> = ctx;
		return __on_refresh(err, _, ctx);
	}

}