package nvim.vim.lsp;

@:native("vim.lsp.semantic_tokens") extern class SemanticTokens {
	/**
		 for testing only! there is no guarantee of API stability with this!
		
	**/
	static private var __STHighlighter : nvim.type.STHighlighter;

	/**
		 |lsp-handler| for the method `workspace/semanticTokens/refresh`
		
		 Refresh requests are sent by the server to indicate a project-wide change
		 that requires all tokens to be re-requested by the client. This handler will
		 invalidate the current results of all buffers and automatically kick off a
		 new request for buffers that are displayed in a window. For those that aren't, a
		 the BufWinEnter event should take care of it next time it's displayed.
	**/
	static function _refresh(err:Any, _:Any, ctx:Any):nvim.type.vim.NIL;

	@:native("enable")
	private static function __enable(?enable:Bool, ?filter:nvim.type.vim.lsp.capability.enable.Filter):Dynamic;

	/**
		 Enables or disables semantic tokens for the {filter}ed scope.
		
		 To "toggle", pass the inverse of `is_enabled()`:
		
		 ```lua
		 vim.lsp.semantic_tokens.enable(not vim.lsp.semantic_tokens.is_enabled())
		 ```
		
		@*param* `enable` — true/nil to enable, false to disable
	**/
	inline static function enable(?enable:Bool, ?filter:nvim.type.vim.lsp.capability.enable.Filter):Dynamic {
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.capability.enable.Filter> = filter;
		return __enable(enable, filter);
	}

	/**
		 Force a refresh of all semantic tokens
		
		 Only has an effect if the buffer is currently active for semantic token
		 highlighting (|vim.lsp.semantic_tokens.enable()| has been called for it)
		
		@*param* `bufnr` — filter by buffer. All buffers if nil, current
		
		       buffer if 0
	**/
	static function force_refresh(?bufnr:Null<Int>):Dynamic;

	/**
		 Return the semantic token(s) at the given position.
		 If called without arguments, returns the token under the cursor.
		
		@*param* `bufnr` — Buffer number (0 for current buffer, default)
		
		@*param* `row` — Position row (default cursor position)
		
		@*param* `col` — Position column (default cursor position)
		
		
		@*return* — (table|nil) List of tokens at position. Each token has
		
		        the following fields:
		        - line (integer) line number, 0-based
		        - start_col (integer) start column, 0-based
		        - end_line (integer) end line number, 0-based
		        - end_col (integer) end column, 0-based
		        - type (string) token type as string, e.g. "variable"
		        - modifiers (table) token modifiers as a set. E.g., { static = true, readonly = true }
		        - client_id (integer)
	**/
	static function get_at_pos(?bufnr:Null<Int>, ?row:Null<Int>, ?col:Null<Int>):Null<lua.Table<Int, nvim.type.STTokenRangeInspect>>;

	@:native("highlight_token")
	private static function __highlight_token(token:lua.Table.AnyTable, bufnr:Int, client_id:Int, hl_group:String, ?opts:nvim.type.vim.lsp.semantic_tokens.highlight_token.Opts):Dynamic;

	/**
		 Highlight a semantic token.
		
		 Apply an extmark with a given highlight group for a semantic token. The
		 mark will be deleted by the semantic token engine when appropriate; for
		 example, when the LSP sends updated tokens. This function is intended for
		 use inside |LspTokenUpdate| callbacks.
		
		@*param* `token` — Semantic token, provided as `ev.data.token` in |LspTokenUpdate|
		
		@*param* `bufnr` — Buffer to highlight, or `0` for current buffer.
		
		@*param* `client_id` — ID of the |vim.lsp.Client|
		
		@*param* `hl_group` — Highlight group name
		
		@*param* `opts` — Optional parameters:
	**/
	inline static function highlight_token(token:lua.Table.AnyTable, bufnr:Int, client_id:Int, hl_group:String, ?opts:nvim.type.vim.lsp.semantic_tokens.highlight_token.Opts):Dynamic {
		final token:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = token;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.semantic_tokens.highlight_token.Opts> = opts;
		return __highlight_token(token, bufnr, client_id, hl_group, opts);
	}

	@:native("is_enabled")
	private static function __is_enabled(?filter:nvim.type.vim.lsp.capability.enable.Filter):nvim.type.False;

	/**
		 Query whether semantic tokens is enabled in the {filter}ed scope
	**/
	inline static function is_enabled(?filter:nvim.type.vim.lsp.capability.enable.Filter):nvim.type.False {
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.capability.enable.Filter> = filter;
		return __is_enabled(filter);
	}

	@:native("start")
	private static function __start(bufnr:Int, client_id:Int, ?opts:lua.Table.AnyTable):Dynamic;

	/**
		 Start the semantic token highlighting engine for the given buffer with the
		 given client. The client must already be attached to the buffer.
		
		 NOTE: This is currently called automatically by |vim.lsp.buf_attach_client()|. To
		 opt-out of semantic highlighting with a server that supports it, you can
		 delete the semanticTokensProvider table from the {server_capabilities} of
		 your client in your |LspAttach| callback or your configuration's
		 `on_attach` callback:
		
		 ```lua
		 client.server_capabilities.semanticTokensProvider = nil
		 ```
		
		@*param* `bufnr` — Buffer number, or `0` for current buffer
		
		@*param* `client_id` — The ID of the |vim.lsp.Client|
		
		@*param* `opts` — Optional keyword arguments
		
		  - debounce (integer, default: 200): Debounce token requests
		        to the server by the given number in milliseconds
	**/
	@:deprecated
	inline static function start(bufnr:Int, client_id:Int, ?opts:lua.Table.AnyTable):Dynamic {
		final opts:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = opts;
		return __start(bufnr, client_id, opts);
	}

	/**
		 Stop the semantic token highlighting engine for the given buffer with the
		 given client.
		
		@*param* `bufnr` — Buffer number, or `0` for current buffer
		
		@*param* `client_id` — The ID of the |vim.lsp.Client|
	**/
	@:deprecated
	static function stop(bufnr:Int, client_id:Int):Dynamic;

}