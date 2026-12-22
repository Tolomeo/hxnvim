package nvim.vim.lsp;

@:native("vim.lsp.codelens") extern class Codelens {
	@:deprecated
	static function clear(?client_id:Int, ?bufnr:Int):Dynamic;

	@:native("display")
	private static function __display(?lenses:lua.Table<Int, nvim.type.lsp.CodeLens>, bufnr:Int, client_id:Int):Dynamic;

	/**
		@*param* `lenses` — lenses to display
	**/
	@:deprecated
	inline static function display(?lenses:Array<nvim.type.lsp.CodeLens>, bufnr:Int, client_id:Int):Dynamic {
		final lenses:nvim.helper.Native.LuaArray<nvim.type.lsp.CodeLens> = lenses;
		return __display(lenses, bufnr, client_id);
	}

	@:native("enable")
	private static function __enable(?enable:Bool, ?filter:nvim.type.vim.lsp.capability.enable.Filter):Dynamic;

	/**
		 Enables or disables code lens for the {filter}ed scope.
		
		 To "toggle", pass the inverse of `is_enabled()`:
		
		 ```lua
		 vim.lsp.codelens.enable(not vim.lsp.codelens.is_enabled())
		 ```
		
		 To run a code lens, see |vim.lsp.codelens.run()|.
		
		@*param* `enable` — true/nil to enable, false to disable
	**/
	inline static function enable(?enable:Bool, ?filter:nvim.type.vim.lsp.capability.enable.Filter):Dynamic {
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.capability.enable.Filter> = filter;
		return __enable(enable, filter);
	}

	@:native("get")
	private static function __get(?filter:nvim.type.vim.lsp.codelens.get.Filter):lua.Table<Int, nvim.type.vim.lsp.codelens.get.Result>;

	/**
		 Get all code lenses in the {filter}ed scope.
	**/
	inline static function get(?filter:nvim.type.vim.lsp.codelens.get.Filter):lua.Table<Int, nvim.type.vim.lsp.codelens.get.Result> {
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.codelens.get.Filter> = filter;
		return __get(filter);
	}

	@:native("is_enabled")
	private static function __is_enabled(?filter:nvim.type.vim.lsp.capability.enable.Filter):Bool;

	/**
		 Query whether code lens is enabled in the {filter}ed scope
		
		@*return* `whether` — code lens is enabled.
	**/
	inline static function is_enabled(?filter:nvim.type.vim.lsp.capability.enable.Filter):Bool {
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.capability.enable.Filter> = filter;
		return __is_enabled(filter);
	}

	@:native("on_codelens")
	private static function __on_codelens(?err:nvim.type.lsp.ResponseError, result:lua.Table<Int, nvim.type.lsp.CodeLens>, ctx:nvim.type.lsp.HandlerContext):Dynamic;

	@:deprecated
	inline static function on_codelens(?err:nvim.type.lsp.ResponseError, result:Array<nvim.type.lsp.CodeLens>, ctx:nvim.type.lsp.HandlerContext):Dynamic {
		final err:nvim.helper.Native.LuaObject<nvim.type.lsp.ResponseError> = err;
		final result:nvim.helper.Native.LuaArray<nvim.type.lsp.CodeLens> = result;
		final ctx:nvim.helper.Native.LuaObject<nvim.type.lsp.HandlerContext> = ctx;
		return __on_codelens(err, result, ctx);
	}

	/**
		 |lsp-handler| for the method `workspace/codeLens/refresh`
	**/
	static private var on_refresh : nvim.type.lsp.Handler;

	@:native("refresh")
	private static function __refresh(?opts:nvim.type.vim.lsp.codelens.refresh.Opts):Dynamic;

	/**
		@*param* `opts` — Optional fields
	**/
	@:deprecated
	inline static function refresh(?opts:nvim.type.vim.lsp.codelens.refresh.Opts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.codelens.refresh.Opts> = opts;
		return __refresh(opts);
	}

	@:native("run")
	private static function __run(?opts:nvim.type.vim.lsp.codelens.run.Opts):Dynamic;

	/**
		 Run code lens at the current cursor position.
	**/
	inline static function run(?opts:nvim.type.vim.lsp.codelens.run.Opts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.codelens.run.Opts> = opts;
		return __run(opts);
	}

	@:native("save")
	private static function __save(?lenses:lua.Table<Int, nvim.type.lsp.CodeLens>, bufnr:Int, client_id:Int):Dynamic;

	/**
		@*param* `lenses` — lenses to store
	**/
	@:deprecated
	inline static function save(?lenses:Array<nvim.type.lsp.CodeLens>, bufnr:Int, client_id:Int):Dynamic {
		final lenses:nvim.helper.Native.LuaArray<nvim.type.lsp.CodeLens> = lenses;
		return __save(lenses, bufnr, client_id);
	}

}