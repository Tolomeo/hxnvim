package nvim.vim.lsp;

@:native("vim.lsp._watchfiles") extern class Watchfiles {
	/**
		 Default excludes the same as VSCode's `files.watcherExclude` setting.
		 https://github.com/microsoft/vscode/blob/eef30e7165e19b33daa1e15e92fa34ff4a5df0d3/src/vs/workbench/contrib/files/browser/files.contribution.ts#L261
		parsed Lpeg pattern
	**/
	static var _poll_exclude_pattern : nvim.type.vim.lpeg.Pattern;

	@:native("_watchfunc")
	private static function ___watchfunc(path:String, ?opts:nvim.type.vim._watch.Opts, callback:nvim.type.vim._watch.Callback):() -> Dynamic;

	inline static function _watchfunc(path:String, ?opts:nvim.type.vim._watch.Opts, callback:nvim.type.vim._watch.Callback):() -> Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim._watch.Opts> = opts;
		final callback:nvim.helper.Native.LuaObject<nvim.type.vim._watch.Callback> = callback;
		return ___watchfunc(path, opts, callback);
	}

	static function cancel(client_id:Int):Dynamic;

	@:native("register")
	private static function __register(reg:nvim.type.lsp.Registration, client_id:Int):Dynamic;

	/**
		 Registers the workspace/didChangeWatchedFiles capability dynamically.
		
		@*param* `reg` — LSP Registration object.
		
		@*param* `client_id` — Client ID.
	**/
	inline static function register(reg:nvim.type.lsp.Registration, client_id:Int):Dynamic {
		final reg:nvim.helper.Native.LuaObject<nvim.type.lsp.Registration> = reg;
		return __register(reg, client_id);
	}

	@:native("unregister")
	private static function __unregister(unreg:nvim.type.lsp.Unregistration, client_id:Int):Dynamic;

	/**
		 Unregisters the workspace/didChangeWatchedFiles capability dynamically.
		
		@*param* `unreg` — LSP Unregistration object.
		
		@*param* `client_id` — Client ID.
	**/
	inline static function unregister(unreg:nvim.type.lsp.Unregistration, client_id:Int):Dynamic {
		final unreg:nvim.helper.Native.LuaObject<nvim.type.lsp.Unregistration> = unreg;
		return __unregister(unreg, client_id);
	}

}