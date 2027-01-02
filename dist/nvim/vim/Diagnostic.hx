package nvim.vim;

@:native("vim.diagnostic") extern class Diagnostic {
	@:native("_get_virt_text_chunks")
	private static function ___get_virt_text_chunks(line_diags:lua.Table<Int, nvim.type.vim.Diagnostic>, opts:nvim.type.vim.diagnostic.opts.VirtualText):Null<lua.Table.AnyTable>;

	/**
		 Get virtual text chunks to display using |nvim_buf_set_extmark()|.
		
		 Exported for backward compatibility with
		 vim.lsp.diagnostic.get_virtual_text_chunks_for_line(). When that function is eventually removed,
		 this can be made local.
	**/
	inline static private function _get_virt_text_chunks(line_diags:lua.Table<Int, nvim.type.vim.Diagnostic>, opts:nvim.type.vim.diagnostic.opts.VirtualText):Null<lua.Table.AnyTable> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.diagnostic.opts.VirtualText> = opts;
		return ___get_virt_text_chunks(line_diags, opts);
	}

	@:native("config")
	private static function __config(?opts:nvim.type.vim.diagnostic.Opts, ?namespace:Int):Null<nvim.type.vim.diagnostic.Opts>;

	/**
		 Configure diagnostic options globally or for a specific diagnostic
		 namespace.
		
		 Configuration can be specified globally, per-namespace, or ephemerally
		 (i.e. only for a single call to |vim.diagnostic.set()| or
		 |vim.diagnostic.show()|). Ephemeral configuration has highest priority,
		 followed by namespace configuration, and finally global configuration.
		
		 For example, if a user enables virtual text globally with
		
		 ```lua
		 vim.diagnostic.config({ virtual_text = true })
		 ```
		
		 and a diagnostic producer sets diagnostics with
		
		 ```lua
		 vim.diagnostic.set(ns, 0, diagnostics, { virtual_text = false })
		 ```
		
		 then virtual text will not be enabled for those diagnostics.
		
		@*param* `opts` — When omitted or `nil`, retrieve the current
		
		       configuration. Otherwise, a configuration table (see |vim.diagnostic.Opts|).
		
		@*param* `namespace` — Update the options for the given namespace.
		
		                          When omitted, update the global diagnostic options.
		
		@*return* — : Current diagnostic config if {opts} is omitted.
	**/
	inline static function config(?opts:nvim.type.vim.diagnostic.Opts, ?namespace:Int):Null<nvim.type.vim.diagnostic.Opts> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.diagnostic.Opts> = opts;
		return __config(opts, namespace);
	}

	@:native("count")
	private static function __count(?bufnr:Int, ?opts:nvim.type.vim.diagnostic.GetOpts):lua.Table<Int, Int>;

	/**
		 Get current diagnostics count.
		
		@*param* `bufnr` — Buffer number to get diagnostics from. Use 0 for
		
		                      current buffer or nil for all buffers.
		
		@*return* — : Table with actually present severity values as keys
		
		                (see |diagnostic-severity|) and integer counts as values.
	**/
	inline static function count(?bufnr:Int, ?opts:nvim.type.vim.diagnostic.GetOpts):lua.Table<Int, Int> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.diagnostic.GetOpts> = opts;
		return __count(bufnr, opts);
	}

	@:native("enable")
	private static function __enable(?enable:Null<Bool>, ?filter:nvim.type.vim.diagnostic.Filter):Dynamic;

	/**
		 Enables or disables diagnostics.
		
		 To "toggle", pass the inverse of `is_enabled()`:
		
		 ```lua
		 vim.diagnostic.enable(not vim.diagnostic.is_enabled())
		 ```
		
		@*param* `enable` — true/nil to enable, false to disable
	**/
	inline static function enable(?enable:Null<Bool>, ?filter:nvim.type.vim.diagnostic.Filter):Dynamic {
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim.diagnostic.Filter> = filter;
		return __enable(enable, filter);
	}

	@:native("fromqflist")
	private static function __fromqflist(list:lua.Table<Int, nvim.type.vim.quickfix.Entry>, ?opts:nvim.type.vim.diagnostic.fromqflist.Opts):lua.Table<Int, nvim.type.vim.Diagnostic>;

	/**
		 Convert a list of quickfix items to a list of diagnostics.
		
		@*param* `list` — List of quickfix items from |getqflist()| or |getloclist()|.
	**/
	inline static function fromqflist(list:Array<nvim.type.vim.quickfix.Entry>, ?opts:nvim.type.vim.diagnostic.fromqflist.Opts):lua.Table<Int, nvim.type.vim.Diagnostic> {
		final list:nvim.helper.Native.LuaArray<nvim.type.vim.quickfix.Entry> = list;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.diagnostic.fromqflist.Opts> = opts;
		return __fromqflist(list, opts);
	}

	@:native("get")
	private static function __get(?bufnr:Int, ?opts:nvim.type.vim.diagnostic.GetOpts):lua.Table<Int, nvim.type.vim.Diagnostic>;

	/**
		 Get current diagnostics.
		
		 Modifying diagnostics in the returned table has no effect.
		 To set diagnostics in a buffer, use |vim.diagnostic.set()|.
		
		@*param* `bufnr` — Buffer number to get diagnostics from. Use 0 for
		
		                      current buffer or nil for all buffers.
		
		@*return* — : Fields `bufnr`, `end_lnum`, `end_col`, and `severity`
		
		                           are guaranteed to be present.
	**/
	inline static function get(?bufnr:Int, ?opts:nvim.type.vim.diagnostic.GetOpts):lua.Table<Int, nvim.type.vim.Diagnostic> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.diagnostic.GetOpts> = opts;
		return __get(bufnr, opts);
	}

	/**
		 Get namespace metadata.
		
		@*param* `namespace` — Diagnostic namespace
		
		@*return* — : Namespace metadata
	**/
	static function get_namespace(namespace:Int):nvim.type.vim.diagnostic.NS;

	/**
		 Get current diagnostic namespaces.
		
		@*return* — : List of active diagnostic namespaces |vim.diagnostic|.
	**/
	static function get_namespaces():lua.Table<Int, nvim.type.vim.diagnostic.NS>;

	@:native("get_next")
	private static function __get_next(?opts:nvim.type.vim.diagnostic.JumpOpts):Null<nvim.type.vim.Diagnostic>;

	/**
		 Get the next diagnostic closest to the cursor position.
		
		@*return* — : Next diagnostic
	**/
	inline static function get_next(?opts:nvim.type.vim.diagnostic.JumpOpts):Null<nvim.type.vim.Diagnostic> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.diagnostic.JumpOpts> = opts;
		return __get_next(opts);
	}

	@:native("get_next_pos")
	private static function __get_next_pos(?opts:nvim.type.vim.diagnostic.JumpOpts):haxe.extern.EitherType<lua.Table.AnyTable, Bool>;

	/**
		 Return the position of the next diagnostic in the current buffer.
		
		@*return* — : Next diagnostic position as a `(row, col)` tuple or false if no next
		
		                      diagnostic.
		
		```lua
		return #1:
		    | false
		```
	**/
	@:deprecated
	inline static function get_next_pos(?opts:nvim.type.vim.diagnostic.JumpOpts):haxe.extern.EitherType<lua.Table.AnyTable, Bool> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.diagnostic.JumpOpts> = opts;
		return __get_next_pos(opts);
	}

	@:native("get_prev")
	private static function __get_prev(?opts:nvim.type.vim.diagnostic.JumpOpts):Null<nvim.type.vim.Diagnostic>;

	/**
		 Get the previous diagnostic closest to the cursor position.
		
		@*return* — : Previous diagnostic
	**/
	inline static function get_prev(?opts:nvim.type.vim.diagnostic.JumpOpts):Null<nvim.type.vim.Diagnostic> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.diagnostic.JumpOpts> = opts;
		return __get_prev(opts);
	}

	@:native("get_prev_pos")
	private static function __get_prev_pos(?opts:nvim.type.vim.diagnostic.JumpOpts):haxe.extern.EitherType<lua.Table.AnyTable, Bool>;

	/**
		 Return the position of the previous diagnostic in the current buffer.
		
		@*return* — : Previous diagnostic position as a `(row, col)` tuple
		
		                     or `false` if there is no prior diagnostic.
		
		```lua
		return #1:
		    | false
		```
	**/
	@:deprecated
	inline static function get_prev_pos(?opts:nvim.type.vim.diagnostic.JumpOpts):haxe.extern.EitherType<lua.Table.AnyTable, Bool> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.diagnostic.JumpOpts> = opts;
		return __get_prev_pos(opts);
	}

	@:native("goto_next")
	private static function __goto_next(?opts:nvim.type.vim.diagnostic.JumpOpts):Dynamic;

	/**
		 Move to the next diagnostic.
	**/
	@:deprecated
	inline static function goto_next(?opts:nvim.type.vim.diagnostic.JumpOpts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.diagnostic.JumpOpts> = opts;
		return __goto_next(opts);
	}

	@:native("goto_prev")
	private static function __goto_prev(?opts:nvim.type.vim.diagnostic.JumpOpts):Dynamic;

	/**
		 Move to the previous diagnostic in the current buffer.
	**/
	@:deprecated
	inline static function goto_prev(?opts:nvim.type.vim.diagnostic.JumpOpts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.diagnostic.JumpOpts> = opts;
		return __goto_prev(opts);
	}

	/**
		 @nodoc
	**/
	static var handlers : lua.Table<String, nvim.type.vim.diagnostic.Handler>;

	/**
		 Hide currently displayed diagnostics.
		
		 This only clears the decorations displayed in the buffer. Diagnostics can
		 be redisplayed with |vim.diagnostic.show()|. To completely remove
		 diagnostics, use |vim.diagnostic.reset()|.
		
		 To hide diagnostics and prevent them from re-displaying, use
		 |vim.diagnostic.enable()|.
		
		@*param* `namespace` — Diagnostic namespace. When omitted, hide
		
		                          diagnostics from all namespaces.
		
		@*param* `bufnr` — Buffer number, or 0 for current buffer. When
		
		                      omitted, hide diagnostics in all buffers.
	**/
	static function hide(?namespace:Int, ?bufnr:Int):Dynamic;

	@:native("is_enabled")
	private static function __is_enabled(?filter:nvim.type.vim.diagnostic.Filter):Bool;

	/**
		 Check whether diagnostics are enabled.
		
		 @since 12
	**/
	inline static function is_enabled(?filter:nvim.type.vim.diagnostic.Filter):Bool {
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim.diagnostic.Filter> = filter;
		return __is_enabled(filter);
	}

	@:native("jump")
	private static function __jump(opts:nvim.type.vim.diagnostic.JumpOpts):Null<nvim.type.vim.Diagnostic>;

	/**
		 Move to a diagnostic.
		
		@*return* — The diagnostic that was moved to.
	**/
	inline static function jump(opts:nvim.type.vim.diagnostic.JumpOpts):Null<nvim.type.vim.Diagnostic> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.diagnostic.JumpOpts> = opts;
		return __jump(opts);
	}

	@:native("match")
	private static function __match(str:String, pat:String, groups:lua.Table<Int, String>, severity_map:lua.Table.AnyTable, ?defaults:lua.Table.AnyTable):Null<nvim.type.vim.Diagnostic>;

	/**
		 Parse a diagnostic from a string.
		
		 For example, consider a line of output from a linter:
		
		 ```
		 WARNING filename:27:3: Variable 'foo' does not exist
		 ```
		
		 This can be parsed into |vim.Diagnostic| structure with:
		
		 ```lua
		 local s = "WARNING filename:27:3: Variable 'foo' does not exist"
		 local pattern = "^(%w+) %w+:(%d+):(%d+): (.+)$"
		 local groups = { "severity", "lnum", "col", "message" }
		 vim.diagnostic.match(s, pattern, groups, { WARNING = vim.diagnostic.WARN })
		 ```
		
		@*param* `str` — String to parse diagnostics from.
		
		@*param* `pat` — Lua pattern with capture groups.
		
		@*param* `groups` — List of fields in a |vim.Diagnostic| structure to
		
		                    associate with captures from {pat}.
		
		@*param* `severity_map` — A table mapping the severity field from {groups}
		
		                          with an item from |vim.diagnostic.severity|.
		
		@*param* `defaults` — Table of default values for any fields not listed in {groups}.
		
		                       When omitted, numeric values default to 0 and "severity" defaults to
		                       ERROR.
		
		@*return* — : |vim.Diagnostic| structure or `nil` if {pat} fails to match {str}.
	**/
	inline static function match(str:String, pat:String, groups:Array<String>, severity_map:lua.Table.AnyTable, ?defaults:lua.Table.AnyTable):Null<nvim.type.vim.Diagnostic> {
		final groups:nvim.helper.Native.LuaArray<String> = groups;
		final severity_map:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = severity_map;
		final defaults:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = defaults;
		return __match(str, pat, groups, severity_map, defaults);
	}

	@:native("open_float")
	private static function __open_float(?opts:nvim.type.vim.diagnostic.opts.Float, ___:haxe.Rest<Dynamic>):nvim.helper.Multireturn<Null<Int>, Null<Int>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Show diagnostics in a floating window.
	**/
	inline static function open_float(?opts:nvim.type.vim.diagnostic.opts.Float, ___:haxe.Rest<Dynamic>):nvim.helper.Multireturn.Return2<Null<Int>, Null<Int>> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.diagnostic.opts.Float> = opts;
		return __open_float(opts, ...___);
	}

	/**
		 Remove all diagnostics from the given namespace.
		
		 Unlike |vim.diagnostic.hide()|, this function removes all saved
		 diagnostics. They cannot be redisplayed using |vim.diagnostic.show()|. To
		 simply remove diagnostic decorations in a way that they can be
		 re-displayed, use |vim.diagnostic.hide()|.
		
		@*param* `namespace` — Diagnostic namespace. When omitted, remove
		
		                          diagnostics from all namespaces.
		
		@*param* `bufnr` — Remove diagnostics for the given buffer. When omitted,
		
		                     diagnostics are removed for all buffers.
	**/
	static function reset(?namespace:Int, ?bufnr:Int):Dynamic;

	@:native("set")
	private static function __set(namespace:Int, bufnr:Int, diagnostics:lua.Table<Int, nvim.type.vim.diagnostic.Set>, ?opts:nvim.type.vim.diagnostic.Opts):Dynamic;

	/**
		 Set diagnostics for the given namespace and buffer.
		
		@*param* `namespace` — The diagnostic namespace
		
		@*param* `bufnr` — Buffer number
		
		@*param* `opts` — Display options to pass to |vim.diagnostic.show()|
	**/
	inline static function set(namespace:Int, bufnr:Int, diagnostics:Array<nvim.type.vim.diagnostic.Set>, ?opts:nvim.type.vim.diagnostic.Opts):Dynamic {
		final diagnostics:nvim.helper.Native.LuaArray<nvim.type.vim.diagnostic.Set> = diagnostics;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.diagnostic.Opts> = opts;
		return __set(namespace, bufnr, diagnostics, opts);
	}

	@:native("setloclist")
	private static function __setloclist(?opts:nvim.type.vim.diagnostic.setloclist.Opts):Dynamic;

	/**
		 Add buffer diagnostics to the location list.
	**/
	inline static function setloclist(?opts:nvim.type.vim.diagnostic.setloclist.Opts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.diagnostic.setloclist.Opts> = opts;
		return __setloclist(opts);
	}

	@:native("setqflist")
	private static function __setqflist(?opts:nvim.type.vim.diagnostic.setqflist.Opts):Dynamic;

	/**
		 Add all diagnostics to the quickfix list.
	**/
	inline static function setqflist(?opts:nvim.type.vim.diagnostic.setqflist.Opts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.diagnostic.setqflist.Opts> = opts;
		return __setqflist(opts);
	}

	static var severity : nvim.vim.diagnostic.Severity;

	@:native("show")
	private static function __show(?namespace:Int, ?bufnr:Int, ?diagnostics:lua.Table<Int, nvim.type.vim.Diagnostic>, ?opts:nvim.type.vim.diagnostic.Opts):Dynamic;

	/**
		 Display diagnostics for the given namespace and buffer.
		
		@*param* `namespace` — Diagnostic namespace. When omitted, show
		
		                          diagnostics from all namespaces.
		
		@*param* `bufnr` — Buffer number, or 0 for current buffer. When omitted, show
		
		                      diagnostics in all buffers.
		
		@*param* `diagnostics` — The diagnostics to display. When omitted, use the
		
		                             saved diagnostics for the given namespace and
		                             buffer. This can be used to display a list of diagnostics
		                             without saving them or to display only a subset of
		                             diagnostics. May not be used when {namespace}
		                             or {bufnr} is nil.
		
		@*param* `opts` — Display options.
	**/
	inline static function show(?namespace:Int, ?bufnr:Int, ?diagnostics:Array<nvim.type.vim.Diagnostic>, ?opts:nvim.type.vim.diagnostic.Opts):Dynamic {
		final diagnostics:nvim.helper.Native.LuaArray<nvim.type.vim.Diagnostic> = diagnostics;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.diagnostic.Opts> = opts;
		return __show(namespace, bufnr, diagnostics, opts);
	}

	/**
		 Returns formatted string with diagnostics for the current buffer.
		 The severities with 0 diagnostics are left out.
		 Example `E:2 W:3 I:4 H:5`
		
		 To customise appearance, see |vim.diagnostic.Opts.Status|.
		
		@*param* `bufnr` — Buffer number to get diagnostics from.
		
		                      Defaults to 0 for the current buffer
	**/
	static function status(?bufnr:Int):String;

	@:native("toqflist")
	private static function __toqflist(diagnostics:lua.Table<Int, nvim.type.vim.Diagnostic>):lua.Table<Int, lua.Table.AnyTable>;

	/**
		 Convert a list of diagnostics to a list of quickfix items that can be
		 passed to |setqflist()| or |setloclist()|.
		
		@*return* — : Quickfix list items |setqflist-what|
	**/
	inline static function toqflist(diagnostics:Array<nvim.type.vim.Diagnostic>):lua.Table<Int, lua.Table.AnyTable> {
		final diagnostics:nvim.helper.Native.LuaArray<nvim.type.vim.Diagnostic> = diagnostics;
		return __toqflist(diagnostics);
	}

}