package nvim.type.vim.lsp;

@:structInit class ClientConfig {
	/**
		
		 Callback which can modify parameters before they are sent to the server. Invoked before LSP
		 "initialize" phase (after `cmd` is invoked), where `params` is the parameters being sent to the
		 server and `config` is the config passed to |vim.lsp.start()|.
		
		 Hint: use |vim.tbl_deep_extend()| to set nested fields easily.
		 ```lua
		 before_init = function(_, config)
		   config.settings = vim.tbl_deep_extend('force',
		     config.settings,
		     { tailwindCSS = { experimental = { configFile = find_tailwind_global_css() } } }
		   )
		 end
		 ```
	**/
	@:optional
	extern public var before_init : Null<(params:nvim.type.lsp.InitializeParams, config:nvim.type.vim.lsp.ClientConfig) -> Dynamic>;

	/**
		 Map overriding the default capabilities defined by |vim.lsp.protocol.make_client_capabilities()|,
		 passed to the language server on initialization. Hint: use make_client_capabilities() and modify
		 its result.
		 - Note: To send an empty dictionary use |vim.empty_dict()|, else it will be encoded as an
		   array.
	**/
	@:optional
	extern public var capabilities : Null<nvim.type.lsp.ClientCapabilities>;

	/**
		
		 Command `string[]` that launches the language server (treated as in |jobstart()|, must be
		 absolute or on `$PATH`, shell constructs like "~" are not expanded), or function that creates an
		 RPC client (or an in-process |lsp-server|). Function receives a `dispatchers` table and the
		 resolved `config`, and must return an object in the form of |vim.lsp.rpc.PublicClient|.
		 - See |vim.lsp.rpc.request()| |vim.lsp.rpc.notify()|
		 - For TCP there is a builtin RPC client factory: |vim.lsp.rpc.connect()|
	**/
	extern public var cmd : haxe.extern.EitherType<(dispatchers:nvim.type.vim.lsp.rpc.Dispatchers, config:nvim.type.vim.lsp.ClientConfig) -> nvim.type.vim.lsp.rpc.PublicClient, lua.Table<Int, String>>;

	/**
		
		 Directory to launch the `cmd` process. Not related to `root_dir`.
		 (default: cwd)
	**/
	@:optional
	extern public var cmd_cwd : Null<String>;

	/**
		
		 Environment variables passed to the LSP process on spawn. Non-string values are coerced to
		 string.
		 Example:
		 ```lua
		 { PORT = 8080, HOST = '0.0.0.0' }
		 ```
	**/
	@:optional
	extern public var cmd_env : Null<lua.Table.AnyTable>;

	/**
		
		 Map of client-defined commands overriding the global |vim.lsp.commands|.
	**/
	@:optional
	extern public var commands : Null<lua.Table<String, (command:nvim.type.lsp.Command, ctx:lua.Table.AnyTable) -> Dynamic>>;

	/**
		
		 Daemonize the server process so that it runs in a separate process group from Nvim.
		 Nvim will shutdown the process on exit, but if Nvim fails to exit cleanly this could leave
		 behind orphaned server processes.
		 (default: `true`)
	**/
	@:optional
	extern public var detached : Null<Bool>;

	/**
		
		 Decides if/when to force-stop the server after sending the "shutdown" request. See |Client:stop()|.
		 Note: when Nvim itself is exiting,
		 - `false`: Nvim will not force-stop LSP server(s).
		 - `true`: Nvim will force-stop LSP server(s) that did not comply with the "shutdown" request.
		 - `number`: Nvim will wait up to `exit_timeout` milliseconds before performing force-stop.
		 (default: `false`)
	**/
	@:optional
	extern public var exit_timeout : Null<haxe.extern.EitherType<Bool, Int>>;

	/**
		
		 Experimental client flags:
	**/
	@:optional
	extern public var flags : Null<nvim.type.vim.lsp.client.Flags>;

	/**
		
		 Language ID as string. Defaults to the buffer filetype.
	**/
	@:optional
	extern public var get_language_id : Null<(bufnr:Int, filetype:String) -> String>;

	/**
		
		 Map of LSP method names to |lsp-handler|s.
	**/
	@:optional
	extern public var handlers : Null<lua.Table<String, haxe.Constraints.Function>>;

	/**
		
		 Values to pass in the initialization request as `initializationOptions`. See `initialize` in
		 the LSP spec.
	**/
	@:optional
	extern public var init_options : Null<nvim.type.lsp.LSPObject>;

	/**
		
		 Name in logs and user messages.
		 (default: client-id)
	**/
	@:optional
	extern public var name : Null<String>;

	/**
		
		 Called "position encoding" in LSP spec. The encoding that the LSP server expects, used for
		 communication. Not validated. Can be modified in `on_init` before text is sent to the server.
	**/
	@:optional
	extern public var offset_encoding : Null<String>;

	/**
		
		 Callback invoked when client attaches to a buffer.
	**/
	@:optional
	extern public var on_attach : Null<nvim.type.ElemOrList<(client:nvim.type.vim.lsp.Client, bufnr:Int) -> Dynamic>>;

	/**
		
		 Callback invoked when the client operation throws an error. `code` is a number describing the error.
		 Other arguments may be passed depending on the error kind.  See `vim.lsp.rpc.client_errors`
		 for possible errors. Use `vim.lsp.rpc.client_errors[code]` to get human-friendly name.
	**/
	@:optional
	extern public var on_error : Null<(code:Int, err:String) -> Dynamic>;

	/**
		 Callback invoked on client exit.
		   - code: exit code of the process
		   - signal: number describing the signal used to terminate (if any)
		   - client_id: client handle
	**/
	@:optional
	extern public var on_exit : Null<nvim.type.ElemOrList<(code:Int, signal:Int, client_id:Int) -> Dynamic>>;

	/**
		
		 Callback invoked after LSP "initialize", where `result` is a table of `capabilities` and
		 anything else the server may send. For example, clangd sends `init_result.offsetEncoding` if
		 `capabilities.offsetEncoding` was sent to it. You can only modify the `client.offset_encoding`
		 here before any notifications are sent.
	**/
	@:optional
	extern public var on_init : Null<nvim.type.ElemOrList<(client:nvim.type.vim.lsp.Client, init_result:nvim.type.lsp.InitializeResult) -> Dynamic>>;

	/**
		
		 Directory where the LSP server will base its workspaceFolders, rootUri, and rootPath on initialization.
	**/
	@:optional
	extern public var root_dir : Null<String>;

	/**
		
		 Map of language server-specific settings, decided by the client. Sent to the LS if requested via
		 `workspace/configuration`. Keys are case-sensitive.
	**/
	@:optional
	extern public var settings : Null<nvim.type.lsp.LSPObject>;

	/**
		
		 Passed directly to the language server in the initialize request. Invalid/empty values will
		 (default: "off")
	**/
	@:optional
	extern public var trace : Null<String>;

	/**
		
		 List of workspace folders passed to the language server. For backwards compatibility rootUri and
		 rootPath are derived from the first workspace folder in this list. Can be `null` if the client
		 supports workspace folders but none are configured. See `workspaceFolders` in LSP spec.
	**/
	@:optional
	extern public var workspace_folders : Null<lua.Table<Int, nvim.type.lsp.WorkspaceFolder>>;

	/**
		
		 Server requires a workspace (no "single file" support). Note: Without
		 a workspace, cross-file features (navigation, hover) may or may not work depending on the
		 language server, even if the server doesn't require a workspace.
		 (default: `false`)
	**/
	@:optional
	extern public var workspace_required : Null<Bool>;

}