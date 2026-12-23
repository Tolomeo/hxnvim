package nvim.vim.lsp;

@:native("vim.lsp.buf") extern class Buf {
	/**
		 Add the folder at path to the workspace folders. If {path} is
		 not provided, the user will be prompted for a path using |input()|.
	**/
	static function add_workspace_folder(?workspace_folder:String):Dynamic;

	/**
		 Removes document highlights from current buffer.
	**/
	static function clear_references():Dynamic;

	@:native("code_action")
	private static function __code_action(?opts:nvim.type.vim.lsp.buf.code_action.Opts):Dynamic;

	/**
		 Selects a code action (LSP: "textDocument/codeAction" request) available at cursor position.
		
		See:
		  * ~https~ ://microsoft.github.io/language-server-protocol/specifications/specification-current/#textDocument_codeAction
		  * [vim.lsp.protocol.CodeActionTriggerKind](file:///usr/local/share/nvim/runtime/lua/vim/lsp/protocol.lua#306#2)
	**/
	inline static function code_action(?opts:nvim.type.vim.lsp.buf.code_action.Opts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.buf.code_action.Opts> = opts;
		return __code_action(opts);
	}

	@:native("completion")
	private static function __completion(context:lua.Table.AnyTable):nvim.helper.Multireturn<lua.Table<Int, Int>, haxe.Constraints.Function, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Retrieves the completion items at the current cursor position. Can only be
		 called in Insert mode.
		
		@*param* `context` — (context support not yet implemented) Additional information
		
		 about the context in which a completion was triggered (how it was triggered,
		 and by which trigger character, if applicable)
		
		See: [vim.lsp.protocol.CompletionTriggerKind](file:///usr/local/share/nvim/runtime/lua/vim/lsp/protocol.lua#89#2)
	**/
	@:deprecated
	inline static function completion(context:lua.Table.AnyTable):nvim.helper.Multireturn.Return2<lua.Table<Int, Int>, haxe.Constraints.Function> {
		final context:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = context;
		return __completion(context);
	}

	@:native("declaration")
	private static function __declaration(?opts:nvim.type.vim.lsp.LocationOpts):Dynamic;

	/**
		 Jumps to the declaration of the symbol under the cursor.
		 @note Many servers do not implement this method. Generally, see |vim.lsp.buf.definition()| instead.
	**/
	inline static function declaration(?opts:nvim.type.vim.lsp.LocationOpts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.LocationOpts> = opts;
		return __declaration(opts);
	}

	@:native("definition")
	private static function __definition(?opts:nvim.type.vim.lsp.LocationOpts):Dynamic;

	/**
		 Jumps to the definition of the symbol under the cursor.
	**/
	inline static function definition(?opts:nvim.type.vim.lsp.LocationOpts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.LocationOpts> = opts;
		return __definition(opts);
	}

	/**
		 Send request to the server to resolve document highlights for the current
		 text document position. This request can be triggered by a  key mapping or
		 by events such as `CursorHold`, e.g.:
		
		 ```vim
		 autocmd CursorHold  <buffer> lua vim.lsp.buf.document_highlight()
		 autocmd CursorHoldI <buffer> lua vim.lsp.buf.document_highlight()
		 autocmd CursorMoved <buffer> lua vim.lsp.buf.clear_references()
		 ```
		
		 Note: Usage of |vim.lsp.buf.document_highlight()| requires the following highlight groups
		       to be defined or you won't be able to see the actual highlights.
		         |hl-LspReferenceText|
		         |hl-LspReferenceRead|
		         |hl-LspReferenceWrite|
	**/
	static function document_highlight():Dynamic;

	@:native("document_symbol")
	private static function __document_symbol(?opts:nvim.type.vim.lsp.ListOpts):Dynamic;

	/**
		 Lists all symbols in the current buffer in the |location-list|.
	**/
	inline static function document_symbol(?opts:nvim.type.vim.lsp.ListOpts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.ListOpts> = opts;
		return __document_symbol(opts);
	}

	@:native("execute_command")
	private static function __execute_command(command_params:nvim.type.lsp.ExecuteCommandParams):Dynamic;

	/**
		 Executes an LSP server command.
		See: ~https~ ://microsoft.github.io/language-server-protocol/specifications/specification-current/#workspace_executeCommand
	**/
	@:deprecated
	inline static function execute_command(command_params:nvim.type.lsp.ExecuteCommandParams):Dynamic {
		final command_params:nvim.helper.Native.LuaObject<nvim.type.lsp.ExecuteCommandParams> = command_params;
		return __execute_command(command_params);
	}

	@:native("format")
	private static function __format(?opts:nvim.type.vim.lsp.buf.format.Opts):Dynamic;

	/**
		 Formats a buffer using the attached (and optionally filtered) language
		 server clients.
	**/
	inline static function format(?opts:nvim.type.vim.lsp.buf.format.Opts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.buf.format.Opts> = opts;
		return __format(opts);
	}

	@:native("hover")
	private static function __hover(?config:nvim.type.vim.lsp.buf.hover.Opts):Dynamic;

	/**
		 Displays hover information about the symbol under the cursor in a floating
		 window. The window will be dismissed on cursor move.
		 Calling the function twice will jump into the floating window
		 (thus by default, "KK" will open the hover window and focus it).
		 In the floating window, all commands and mappings are available as usual,
		 except that "q" dismisses the window.
		 You can scroll the contents the same as you would any other buffer.
		
		 Note: to disable hover highlights, add the following to your config:
		
		 ```lua
		 vim.api.nvim_create_autocmd('ColorScheme', {
		   callback = function()
		     vim.api.nvim_set_hl(0, 'LspReferenceTarget', {})
		   end,
		 })
		 ```
	**/
	inline static function hover(?config:nvim.type.vim.lsp.buf.hover.Opts):Dynamic {
		final config:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.buf.hover.Opts> = config;
		return __hover(config);
	}

	@:native("implementation")
	private static function __implementation(?opts:nvim.type.vim.lsp.LocationOpts):Dynamic;

	/**
		 Lists all the implementations for the symbol under the cursor in the
		 quickfix window.
	**/
	inline static function implementation(?opts:nvim.type.vim.lsp.LocationOpts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.LocationOpts> = opts;
		return __implementation(opts);
	}

	/**
		 Lists all the call sites of the symbol under the cursor in the
		 |quickfix| window. If the symbol can resolve to multiple
		 items, the user can pick one in the |inputlist()|.
	**/
	static function incoming_calls():Dynamic;

	/**
		 List workspace folders.
	**/
	static function list_workspace_folders():lua.Table.AnyTable;

	/**
		 Lists all the items that are called by the symbol under the
		 cursor in the |quickfix| window. If the symbol can resolve to
		 multiple items, the user can pick one in the |inputlist()|.
	**/
	static function outgoing_calls():Dynamic;

	@:native("references")
	private static function __references(?context:nvim.type.lsp.ReferenceContext, ?opts:nvim.type.vim.lsp.ListOpts):Dynamic;

	/**
		 Lists all the references to the symbol under the cursor in the quickfix window.
		
		@*param* `context` — Context for the request
		
		See: ~https~ ://microsoft.github.io/language-server-protocol/specifications/specification-current/#textDocument_references
	**/
	inline static function references(?context:nvim.type.lsp.ReferenceContext, ?opts:nvim.type.vim.lsp.ListOpts):Dynamic {
		final context:nvim.helper.Native.LuaObject<nvim.type.lsp.ReferenceContext> = context;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.ListOpts> = opts;
		return __references(context, opts);
	}

	/**
		 Remove the folder at path from the workspace folders. If
		 {path} is not provided, the user will be prompted for
		 a path using |input()|.
	**/
	static function remove_workspace_folder(?workspace_folder:String):Dynamic;

	@:native("rename")
	private static function __rename(?new_name:Null<String>, ?opts:nvim.type.vim.lsp.buf.rename.Opts):Dynamic;

	/**
		 Renames all references to the symbol under the cursor.
		
		@*param* `new_name` — If not provided, the user will be prompted for a new
		
		                name using |vim.ui.input()|.
		
		@*param* `opts` — Additional options:
	**/
	inline static function rename(?new_name:Null<String>, ?opts:nvim.type.vim.lsp.buf.rename.Opts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.buf.rename.Opts> = opts;
		return __rename(new_name, opts);
	}

	/**
		 [lsp-incremental-selection](file:///usr/local/share/nvim/runtime/lua/vim/lsp)
		
		 Expands or contracts a |Visual| selection at cursor, based on ranges given by LSP. The
		 `direction` parameter specifies the number of times to expand the selection. Negative values
		 will shrink the selection.
		
		@*param* `timeout_ms` — (default: `1000`) Maximum time (milliseconds) to wait for a result.
	**/
	static function selection_range(direction:Int, ?timeout_ms:Int):Dynamic;

	@:native("signature_help")
	private static function __signature_help(?config:nvim.type.vim.lsp.buf.signature_help.Opts):Dynamic;

	/**
		 Displays signature information about the symbol under the cursor in a
		 floating window. Allows cycling through signature overloads with `<C-s>`,
		 which can be remapped via `<Plug>(nvim.lsp.ctrl-s)`
		
		 Example:
		
		 ```lua
		 vim.keymap.set('n', '<C-b>', '<Plug>(nvim.lsp.ctrl-s)')
		 ```
	**/
	inline static function signature_help(?config:nvim.type.vim.lsp.buf.signature_help.Opts):Dynamic {
		final config:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.buf.signature_help.Opts> = config;
		return __signature_help(config);
	}

	@:native("type_definition")
	private static function __type_definition(?opts:nvim.type.vim.lsp.LocationOpts):Dynamic;

	/**
		 Jumps to the definition of the type of the symbol under the cursor.
	**/
	inline static function type_definition(?opts:nvim.type.vim.lsp.LocationOpts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.LocationOpts> = opts;
		return __type_definition(opts);
	}

	/**
		 Lists all the subtypes or supertypes of the symbol under the
		 cursor in the |quickfix| window. If the symbol can resolve to
		 multiple items, the user can pick one using |vim.ui.select()|.
		
		```lua
		kind:
		    | "subtypes"
		    | "supertypes"
		```
	**/
	static function typehierarchy(kind:String):Dynamic;

	@:native("workspace_diagnostics")
	private static function __workspace_diagnostics(?opts:nvim.type.vim.lsp.WorkspaceDiagnosticsOpts):Dynamic;

	/**
		 Request workspace-wide diagnostics.
		See: ~https~ ://microsoft.github.io/language-server-protocol/specifications/specification-current/#workspace_dagnostics
	**/
	inline static function workspace_diagnostics(?opts:nvim.type.vim.lsp.WorkspaceDiagnosticsOpts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.WorkspaceDiagnosticsOpts> = opts;
		return __workspace_diagnostics(opts);
	}

	@:native("workspace_symbol")
	private static function __workspace_symbol(?query:String, ?opts:nvim.type.vim.lsp.ListOpts):Dynamic;

	/**
		 Lists all symbols in the current workspace in the quickfix window.
		
		 The list is filtered against {query}; if the argument is omitted from the
		 call, the user is prompted to enter a string on the command line. An empty
		 string means no filtering is done.
		
		@*param* `query` — optional
	**/
	inline static function workspace_symbol(?query:String, ?opts:nvim.type.vim.lsp.ListOpts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.ListOpts> = opts;
		return __workspace_symbol(query, opts);
	}

}