package nvim.vim.lsp;

@:native("vim.lsp.completion") extern class Completion {
	@:native("_convert_results")
	private static function ___convert_results(line:String, lnum:Int, cursor_col:Int, client_id:Int, client_start_boundary:Int, ?server_start_boundary:Int, result:nvim.type.vim.lsp.CompletionResult, encoding:String):nvim.helper.Multireturn<lua.Table<Int, lua.Table.AnyTable>, Null<Int>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		@*param* `line` — line content
		
		@*param* `lnum` — 0-indexed line number
		
		@*param* `client_id` — client ID
		
		@*param* `client_start_boundary` — 0-indexed word boundary
		
		@*param* `server_start_boundary` — 0-indexed word boundary, based on textEdit.range.start.character
		
		```lua
		encoding:
		    | 'utf-8'
		    | 'utf-16'
		    | 'utf-32'
		```
	**/
	inline static function _convert_results(line:String, lnum:Int, cursor_col:Int, client_id:Int, client_start_boundary:Int, ?server_start_boundary:Int, result:nvim.type.vim.lsp.CompletionResult, encoding:String):nvim.helper.Multireturn.Return2<lua.Table<Int, lua.Table.AnyTable>, Null<Int>> {
		final result:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.CompletionResult> = result;
		return ___convert_results(line, lnum, cursor_col, client_id, client_start_boundary, server_start_boundary, result, encoding);
	}

	@:native("_lsp_to_complete_items")
	private static function ___lsp_to_complete_items(result:nvim.type.vim.lsp.CompletionResult, prefix:String, ?client_id:Int, ?server_start_boundary:Int, ?line:String, ?lnum:Int, ?encoding:String):lua.Table<Int, lua.Table.AnyTable>;

	/**
		 Turns the result of a `textDocument/completion` request into vim-compatible
		 |complete-items|.
		
		@*param* `result` — Result of `textDocument/completion`
		
		@*param* `prefix` — prefix to filter the completion items
		
		@*param* `client_id` — Client ID
		
		@*param* `server_start_boundary` — server start boundary
		
		@*param* `line` — current line content
		
		@*param* `lnum` — 0-indexed line number
		
		@*param* `encoding` — encoding
		
		See: ~complete-items~
	**/
	inline static function _lsp_to_complete_items(result:nvim.type.vim.lsp.CompletionResult, prefix:String, ?client_id:Int, ?server_start_boundary:Int, ?line:String, ?lnum:Int, ?encoding:String):lua.Table<Int, lua.Table.AnyTable> {
		final result:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.CompletionResult> = result;
		return ___lsp_to_complete_items(result, prefix, client_id, server_start_boundary, line, lnum, encoding);
	}

	/**
		 Implements 'omnifunc' compatible LSP completion.
		
		 @see |complete-functions|
		 @see |complete-items|
		 @see |CompleteDone|
		
		@*param* `findstart` — 0 or 1, decides behavior
		
		@*param* `base` — findstart=0, text to match against
		
		
		@*return* `Decided` — by {findstart}:
		
		 - findstart=1: column where the completion starts, or -2 or -3
		 - findstart=0: list of matches (actually just calls |complete()|)
	**/
	static function _omnifunc(findstart:Int, base:Int):haxe.extern.EitherType<Int, lua.Table.AnyTable>;

	@:native("enable")
	private static function __enable(enable:Bool, client_id:Int, bufnr:Int, ?opts:nvim.type.vim.lsp.completion.BufferOpts):Dynamic;

	/**
		 Enables or disables completions from the given language client in the given
		 buffer. Effects of enabling completions are:
		
		 - Calling |vim.lsp.completion.get()| uses the enabled clients to retrieve completion candidates.
		 - Selecting a completion item shows a preview popup ("completionItem/resolve") if 'completeopt'
		   has "popup".
		 - Accepting a completion item using `<c-y>` applies side effects like expanding snippets,
		   text edits (e.g. insert import statements) and executing associated commands. This works for
		   completions triggered via autotrigger, 'omnifunc' or [vim.lsp.completion.get()].
		
		 Examples: |lsp-attach| |lsp-completion|
		
		 Note: the behavior of `autotrigger=true` is controlled by the LSP `triggerCharacters` field. You
		 can override it on LspAttach, see |lsp-autocompletion|.
		
		@*param* `enable` — True to enable, false to disable
		
		@*param* `client_id` — Client ID
		
		@*param* `bufnr` — Buffer handle, or 0 for the current buffer
	**/
	inline static function enable(enable:Bool, client_id:Int, bufnr:Int, ?opts:nvim.type.vim.lsp.completion.BufferOpts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.completion.BufferOpts> = opts;
		return __enable(enable, client_id, bufnr, opts);
	}

	@:native("get")
	private static function __get(?opts:nvim.type.vim.lsp.completion.get.Opts):Dynamic;

	/**
		 Triggers LSP completion once in the current buffer, if LSP completion is enabled
		 (see |lsp-attach| |lsp-completion|).
		
		 Used by the default LSP |omnicompletion| provider |vim.lsp.omnifunc()|, thus |i_CTRL-X_CTRL-O|
		 invokes this in LSP-enabled buffers. Use CTRL-Y to select an item from the completion menu.
		 |complete_CTRL-Y|
		
		 To invoke manually with CTRL-space, use this mapping:
		 ```lua
		 -- Use CTRL-space to trigger LSP completion.
		 -- Use CTRL-Y to select an item. |complete_CTRL-Y|
		 vim.keymap.set('i', '<c-space>', function()
		   vim.lsp.completion.get()
		 end)
		 ```
	**/
	inline static function get(?opts:nvim.type.vim.lsp.completion.get.Opts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.completion.get.Opts> = opts;
		return __get(opts);
	}

}