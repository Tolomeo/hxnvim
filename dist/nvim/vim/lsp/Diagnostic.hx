package nvim.vim.lsp;

@:native("vim.lsp.diagnostic") extern class Diagnostic {
	/**
		 Enable pull diagnostics for a buffer
		
		@*param* `bufnr` — Buffer handle, or 0 for current
	**/
	static function _enable(bufnr:Int):Dynamic;

	/**
		 Refresh diagnostics, only if we have attached clients that support it
		
		@*param* `bufnr` — buffer number
		
		@*param* `client_id` — Client ID to refresh (default: all clients)
		
		@*param* `only_visible` — Whether to only refresh for the visible regions of the buffer (default: false)
	**/
	static function _refresh(bufnr:Int, ?client_id:Int, ?only_visible:Bool):Dynamic;

	@:native("_workspace_diagnostics")
	private static function ___workspace_diagnostics(opts:nvim.type.vim.lsp.WorkspaceDiagnosticsOpts):Dynamic;

	/**
		 Request workspace-wide diagnostics.
	**/
	inline static function _workspace_diagnostics(opts:nvim.type.vim.lsp.WorkspaceDiagnosticsOpts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.WorkspaceDiagnosticsOpts> = opts;
		return ___workspace_diagnostics(opts);
	}

	@:native("from")
	private static function __from(diagnostics:lua.Table<Int, nvim.type.vim.Diagnostic>):lua.Table<Int, nvim.type.lsp.Diagnostic>;

	/**
		 Converts the input `vim.Diagnostic`s to LSP diagnostics.
	**/
	inline static function from(diagnostics:Array<nvim.type.vim.Diagnostic>):lua.Table<Int, nvim.type.lsp.Diagnostic> {
		final diagnostics:nvim.helper.Native.LuaArray<nvim.type.vim.Diagnostic> = diagnostics;
		return __from(diagnostics);
	}

	@:native("get_line_diagnostics")
	private static function __get_line_diagnostics(?bufnr:Null<Int>, ?line_nr:Null<Int>, ?opts:{ @:optional
	var severity : Null<nvim.type.lsp.DiagnosticSeverity>; }, ?client_id:Null<Int>):lua.Table.AnyTable;

	/**
		 Get the diagnostics by line
		
		 Marked private as this is used internally by the LSP subsystem, but
		 most users should instead prefer |vim.diagnostic.get()|.
		
		@*param* `bufnr` — The buffer number
		
		@*param* `line_nr` — The line number
		
		         - severity: (lsp.DiagnosticSeverity)
		             - Only return diagnostics with this severity.
		
		@*param* `client_id` — the client id
		
		@*return* `Table` — with map of line number to list of diagnostics.
		
		              Structured: { [1] = {...}, [5] = {.... } }
	**/
	inline static private function get_line_diagnostics(?bufnr:Null<Int>, ?line_nr:Null<Int>, ?opts:{ @:optional
	var severity : Null<nvim.type.lsp.DiagnosticSeverity>; }, ?client_id:Null<Int>):lua.Table.AnyTable {
		final opts:nvim.helper.Native.LuaObject<{ @:optional
var severity : Null<nvim.type.lsp.DiagnosticSeverity>; }> = opts;
		return __get_line_diagnostics(bufnr, line_nr, opts, client_id);
	}

	/**
		 Get the diagnostic namespace associated with an LSP client |vim.diagnostic| for diagnostics
		
		@*param* `client_id` — The id of the LSP client
		
		@*param* `is_pull` — Whether the namespace is for a pull or push client. Defaults to
		
		                        `false` (push).
		
		@*param* `pull_id` — (default: nil) Optional identifier for pull diagnostic providers.
		
		                       Only used if `is_pull` is `true`.
	**/
	static function get_namespace(client_id:Int, ?is_pull:Bool, ?pull_id:String):Int;

	@:native("on_diagnostic")
	private static function __on_diagnostic(?error:nvim.type.lsp.ResponseError, result:nvim.type.lsp.DocumentDiagnosticReport, ctx:nvim.type.lsp.HandlerContext):Dynamic;

	/**
		 |lsp-handler| for the method "textDocument/diagnostic"
		
		 See |vim.diagnostic.config()| for configuration options.
	**/
	inline static function on_diagnostic(?error:nvim.type.lsp.ResponseError, result:nvim.type.lsp.DocumentDiagnosticReport, ctx:nvim.type.lsp.HandlerContext):Dynamic {
		final error:nvim.helper.Native.LuaObject<nvim.type.lsp.ResponseError> = error;
		final result:nvim.helper.Native.LuaObject<nvim.type.lsp.DocumentDiagnosticReport> = result;
		final ctx:nvim.helper.Native.LuaObject<nvim.type.lsp.HandlerContext> = ctx;
		return __on_diagnostic(error, result, ctx);
	}

	@:native("on_publish_diagnostics")
	private static function __on_publish_diagnostics(?_:nvim.type.lsp.ResponseError, params:nvim.type.lsp.PublishDiagnosticsParams, ctx:nvim.type.lsp.HandlerContext):Dynamic;

	/**
		 |lsp-handler| for the method "textDocument/publishDiagnostics"
		
		 See |vim.diagnostic.config()| for configuration options.
	**/
	inline static function on_publish_diagnostics(?_:nvim.type.lsp.ResponseError, params:nvim.type.lsp.PublishDiagnosticsParams, ctx:nvim.type.lsp.HandlerContext):Dynamic {
		final _:nvim.helper.Native.LuaObject<nvim.type.lsp.ResponseError> = _;
		final params:nvim.helper.Native.LuaObject<nvim.type.lsp.PublishDiagnosticsParams> = params;
		final ctx:nvim.helper.Native.LuaObject<nvim.type.lsp.HandlerContext> = ctx;
		return __on_publish_diagnostics(_, params, ctx);
	}

	@:native("on_refresh")
	private static function __on_refresh(err:Any, _:Any, ctx:nvim.type.lsp.HandlerContext):nvim.type.vim.NIL;

	/**
		 |lsp-handler| for the method `workspace/diagnostic/refresh`
	**/
	inline static private function on_refresh(err:Any, _:Any, ctx:nvim.type.lsp.HandlerContext):nvim.type.vim.NIL {
		final ctx:nvim.helper.Native.LuaObject<nvim.type.lsp.HandlerContext> = ctx;
		return __on_refresh(err, _, ctx);
	}

}