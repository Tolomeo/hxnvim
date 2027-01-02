package nvim;

@:native("vim") extern class Vim {
	static var F : nvim.vim.F;

	static var NIL : nvim.type.vim.NIL;

	/**
		 Coerces {x} to an integer and errors if conversion fails.
		
		 This is the throwing counterpart to |vim._tointeger()| and should be used
		 when non-integer input is a programming error.
		
		@*param* `x` — Value to convert.
		
		@*param* `base` — Numeric base passed to `tonumber()`.
		
		@*return* `integer` — Converted integer value.
	**/
	static function _assert_integer(x:Any, ?base:Int):Int;

	/**
		 Returns a shallow copy of `orig`.
		
		 Non-table values are returned as-is. Table keys and values are copied by
		 reference, and the original metatable is preserved. Use |vim.deepcopy()|
		 for a recursive copy.
		
		 @nodoc
	**/
	static function _copy<T>(orig:T):T;

	static function _create_ts_parser(lang:String):nvim.type.TSParser;

	@:native("_create_ts_querycursor")
	private static function ___create_ts_querycursor(node:nvim.type.TSNode, query:nvim.type.TSQuery, ?opts:{ var start_row : Int; var start_col : Int; var end_row : Int; var end_col : Int; @:optional
	var max_start_depth : Null<Int>; @:optional
	var match_limit : Null<Int>; }):nvim.type.TSQueryCursor;

	inline static function _create_ts_querycursor(node:nvim.type.TSNode, query:nvim.type.TSQuery, ?opts:{ var start_row : Int; var start_col : Int; var end_row : Int; var end_col : Int; @:optional
	var max_start_depth : Null<Int>; @:optional
	var match_limit : Null<Int>; }):nvim.type.TSQueryCursor {
		final node:nvim.helper.Native.LuaObject<nvim.type.TSNode> = node;
		final query:nvim.helper.Native.LuaObject<nvim.type.TSQuery> = query;
		final opts:nvim.helper.Native.LuaObject<{ var start_row : Int; var start_col : Int; var end_row : Int; var end_col : Int; @:optional
var max_start_depth : Null<Int>; @:optional
var match_limit : Null<Int>; }> = opts;
		return ___create_ts_querycursor(node, query, opts);
	}

	static function _cs_remote(rcid:Any, server_addr:String, connect_error:String, args:Any):lua.Table.AnyTable;

	/**
		 Creates a module alias/shim that lazy-loads a target module.
		
		 Unlike `vim.defaulttable()` this also:
		 - implements __call
		 - calls vim.deprecate()
		
		@*param* `old_name` — Name of the deprecated module, which will be shimmed.
		
		@*param* `new_name` — Name of the new module, which will be loaded by require().
	**/
	static function _defer_deprecated_module(old_name:String, new_name:String):lua.Table.AnyTable;

	static function _defer_require<T>(root:String, mod:T):T;

	static function _ensure_list<T>(x:haxe.extern.EitherType<T, lua.Table<Int, T>>):lua.Table<Int, T>;

	@:native("_expand_pat")
	private static function ___expand_pat(pat:String, env:Any):nvim.helper.Multireturn<lua.Table<Int, Any>, Int, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Generates a list of possible completions for the str
		 String has the pattern.
		
		 1. Can we get it to just return things in the global namespace with that name prefix
		 2. Can we get it to return things from global namespace even with `print(` in front.
	**/
	inline static function _expand_pat(pat:String, env:Any):nvim.helper.Multireturn.Return2<lua.Table<Int, Any>, Int> {
		return ___expand_pat(pat, env);
	}

	@:native("_expand_pat_get_parts")
	private static function ___expand_pat_get_parts(lua_string:String):nvim.helper.Multireturn<lua.Table<Int, haxe.extern.EitherType<String, lua.Table<Int, String>>>, Int, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	inline static function _expand_pat_get_parts(lua_string:String):nvim.helper.Multireturn.Return2<lua.Table<Int, haxe.extern.EitherType<String, lua.Table<Int, String>>>, Int> {
		return ___expand_pat_get_parts(lua_string);
	}

	/**
		 There are things which have special rules in vim._init_packages
		 for legacy reasons (uri) or for performance (_inspector).
		 most new things should go into a submodule namespace ( vim.foobar.do_thing() )
	**/
	static var _extra : nvim.vim.Extra;

	@:native("_list_insert")
	private static function ___list_insert(t:lua.Table<Int, Any>, first:Int, last:Int, v:Any):Dynamic;

	/**
		 Efficiently insert items into the middle of a list.
		
		 Calling table.insert() in a loop will re-index the tail of the table on
		 every iteration, instead this function will re-index  the table exactly
		 once.
		
		 Based on https://stackoverflow.com/questions/12394841/safely-remove-items-from-an-array-table-while-iterating/53038524#53038524
	**/
	inline static function _list_insert(t:Array<Any>, first:Int, last:Int, v:Any):Dynamic {
		final t:nvim.helper.Native.LuaArray<Any> = t;
		return ___list_insert(t, first, last, v);
	}

	@:native("_list_remove")
	private static function ___list_remove(t:lua.Table<Int, Any>, first:Int, last:Int):Dynamic;

	/**
		 Efficiently remove items from middle of a list.
		
		 Calling table.remove() in a loop will re-index the tail of the table on
		 every iteration, instead this function will re-index  the table exactly
		 once.
		
		 Based on https://stackoverflow.com/questions/12394841/safely-remove-items-from-an-array-table-while-iterating/53038524#53038524
	**/
	inline static function _list_remove(t:Array<Any>, first:Int, last:Int):Dynamic {
		final t:nvim.helper.Native.LuaArray<Any> = t;
		return ___list_remove(t, first, last);
	}

	static function _load_package(name:String):Null<haxe.Constraints.Function>;

	/**
		 Use max 32-bit signed int value to avoid overflow on 32-bit systems. #31633
	**/
	static var _maxint : Float;

	/**
		 Executes the on_key callbacks.
	**/
	static private function _on_key(buf:Any, typed_buf:Any):Bool;

	/**
		 Gets process children from the `pgrep` command.
		 Used by nvim_get_proc_children() as a fallback.
	**/
	static function _os_proc_children(ppid:Any):lua.Table<Int, Int>;

	/**
		 Gets process info from the `ps` command.
		 Used by nvim_get_proc() as a fallback.
	**/
	static function _os_proc_info(pid:Any):lua.Table.AnyTable;

	/**
		@*param* `inspect_strings` — use vim.inspect() for strings
	**/
	static function _print(inspect_strings:Bool, ___:haxe.Rest<Dynamic>):Dynamic;

	static function _resolve_bufnr(?buf:Int):Int;

	static var _so_trails : lua.Table<Int, String>;

	static var _submodules : nvim.vim.Submodules;

	/**
		 Coerces {x} to an integer, like `tonumber()`, but rejects fractional values.
		
		 Returns `nil` if {x} cannot be converted with `tonumber()`, or if the
		 resulting number is not integral.
		
		@*param* `x` — Value to convert.
		
		@*param* `base` — Numeric base passed to `tonumber()`.
		
		@*return* `integer` — Converted integer value, or `nil`.
	**/
	static function _tointeger(x:Any, ?base:Int):Null<Int>;

	static function _truncated_echo_once(msg:Any):Bool;

	static function _ts_add_language_from_object(path:String, lang:String, ?symbol_name:String):Dynamic;

	static function _ts_add_language_from_wasm(path:String, lang:String):Dynamic;

	static function _ts_get_language_version():Int;

	static function _ts_get_minimum_language_version():Int;

	static function _ts_inspect_language(lang:String):nvim.type.TSLangInfo;

	/**
		@*param* `lang` — Language to use for the query
		
		@*param* `query` — Query string in s-expr syntax
	**/
	static function _ts_parse_query(lang:String, query:String):nvim.type.TSQuery;

	static var _watch : nvim.vim.Watch;

	@:native("_with")
	private static function ___with(context:nvim.type.vim.context.Mods, f:haxe.Constraints.Function):Any;

	/**
		 Executes function `f` with the given context specification.
		
		 Notes:
		 - Context `{ buf = buf }` has no guarantees about current window when
		   inside context.
		 - Context `{ buf = buf, win = win }` is yet not allowed, but this seems
		   to be an implementation detail.
		 - There should be no way to revert currently set `context.sandbox = true`
		   (like with nested `vim._with()` calls). Otherwise it kind of breaks the
		   whole purpose of sandbox execution.
		 - Saving and restoring option contexts (`bo`, `go`, `o`, `wo`) trigger
		   `OptionSet` events. This is an implementation issue because not doing it
		   seems to mean using either 'eventignore' option or extra nesting with
		   `{ noautocmd = true }` (which itself is a wrapper for 'eventignore').
		   As `{ go = { eventignore = '...' } }` is a valid context which should be
		   properly set and restored, this is not a good approach.
		   Not triggering `OptionSet` seems to be a good idea, though. So probably
		   only moving context save and restore to lower level might resolve this.
	**/
	inline static function _with(context:nvim.type.vim.context.Mods, f:haxe.Constraints.Function):Any {
		final context:nvim.helper.Native.LuaObject<nvim.type.vim.context.Mods> = context;
		return ___with(context, f);
	}

	static var api : nvim.vim.Api;

	static var b : nvim.type.vim.B;

	static var base64 : nvim.vim.Base64;

	static var bo : haxe.extern.EitherType<{ var ac : Bool; var ai : Bool; var ar : Bool; var autocomplete : Bool; var autoindent : Bool; var autoread : Bool; var backupcopy : String; var bh : String; var bin : Bool; var binary : Bool; var bkc : String; var bl : Bool; var bomb : Bool; var bt : String; var bufhidden : String; var buflisted : Bool; var buftype : String; var busy : Int; var cfu : String; var channel : Int; var ci : Bool; var cin : Bool; var cindent : Bool; var cink : String; var cinkeys : String; var cino : String; var cinoptions : String; var cinscopedecls : String; var cinsd : String; var cinw : String; var cinwords : String; var cms : String; var com : String; var comments : String; var commentstring : String; var complete : String; var completefunc : String; var completeopt : String; var completeslash : String; var copyindent : Bool; var cot : String; var cpt : String; var csl : String; var def : String; var define : String; var dia : String; var dict : String; var dictionary : String; var diffanchors : String; var efm : String; var endoffile : Bool; var endofline : Bool; var eof : Bool; var eol : Bool; var ep : String; var equalprg : String; var errorformat : String; var et : Bool; var expandtab : Bool; var fenc : String; var fex : String; var ff : String; var ffu : String; var fileencoding : String; var fileformat : String; var filetype : String; var findfunc : String; var fixendofline : Bool; var fixeol : Bool; var flp : String; var fo : String; var formatexpr : String; var formatlistpat : String; var formatoptions : String; var formatprg : String; var fp : String; var fs : Bool; var fsync : Bool; var ft : String; var gfm : String; var gp : String; var grepformat : String; var grepprg : String; var imi : Int; var iminsert : Int; var ims : Int; var imsearch : Int; var inc : String; var include : String; var includeexpr : String; var inde : String; var indentexpr : String; var indentkeys : String; var indk : String; var inex : String; var inf : Bool; var infercase : Bool; var isk : String; var iskeyword : String; var keymap : String; var keywordprg : String; var kmp : String; var kp : String; var lisp : Bool; var lispoptions : String; var lispwords : String; var lop : String; var lw : String; var ma : Bool; var makeencoding : String; var makeprg : String; var matchpairs : String; var menc : String; var ml : Bool; var mod : Bool; var modeline : Bool; var modifiable : Bool; var modified : Bool; var mp : String; var mps : String; var nf : String; var nrformats : String; var ofu : String; var omnifunc : String; var pa : String; var path : String; var pi : Bool; var preserveindent : Bool; var qe : String; var quoteescape : String; var readonly : Bool; var ro : Bool; var scbk : Int; var scrollback : Int; var shiftwidth : Int; var si : Bool; var smartindent : Bool; var smc : Int; var softtabstop : Int; var spc : String; var spellcapcheck : String; var spellfile : String; var spelllang : String; var spelloptions : String; var spf : String; var spl : String; var spo : String; var sts : Int; var sua : String; var suffixesadd : String; var sw : Int; var swapfile : Bool; var swf : Bool; var syn : String; var synmaxcol : Int; var syntax : String; var tabstop : Int; var tag : String; var tagcase : String; var tagfunc : String; var tags : String; var tc : String; var textwidth : Int; var tfu : String; var thesaurus : String; var thesaurusfunc : String; var ts : Int; var tsr : String; var tsrfu : String; var tw : Int; var udf : Bool; var ul : Int; var undofile : Bool; var undolevels : Int; var varsofttabstop : String; var vartabstop : String; var vsts : String; var vts : String; var wm : Int; var wrapmargin : Int; }, nvim.type.vim.Bo>;

	/**
		 Invokes |vim-function| or |user-function| {func} with arguments {...}.
		 See also |vim.fn|.
		 Equivalent to:
		
		 ```lua
		 vim.fn[func](file:///usr/local/share/nvim/runtime/lua/vim/_meta/%7B...%7D)
		 ```
	**/
	static function call(func:String, ___:haxe.Rest<Any>):Any;

	/**
		 Executes Vimscript (|Ex-command|s).
		
		 Can be indexed with a command name to get a function, thus you can write `vim.cmd.echo(…)`
		 instead of `vim.cmd{cmd='echo',…}`.
		
		 Examples:
		
		 ```lua
		 -- Single command:
		 vim.cmd('echo 42')
		 -- Multiline script:
		 vim.cmd([[
		   augroup my.group
		     autocmd!
		     autocmd FileType c setlocal cindent
		   augroup END
		 ]])
		
		 -- Ex command :echo "foo". Note: string literals must be double-quoted.
		 vim.cmd('echo "foo"')
		 vim.cmd { cmd = 'echo', args = { '"foo"' } }
		 vim.cmd.echo({ args = { '"foo"' } })
		 vim.cmd.echo('"foo"')
		
		 -- Ex command :write! myfile.txt
		 vim.cmd('write! myfile.txt')
		 vim.cmd { cmd = 'write', args = { 'myfile.txt' }, bang = true }
		 vim.cmd.write { args = { 'myfile.txt' }, bang = true }
		 vim.cmd.write { 'myfile.txt', bang = true }
		
		 -- Ex command :vertical resize +2
		 vim.cmd.resize({ '+2', mods = { vertical = true } })
		
		 -- Pass arg literally, without needing to escape special chars:
		 vim.cmd.edit({ '%foo"|bar#baz"', magic = { file = false, bar = false } })
		 ```
		
		       - The string form supports multiline Vimscript (alias to |nvim_exec2()|, behaves
		         like |:source|).
		       - The table form executes a single command (alias to |nvim_cmd()|).
	**/
	static var cmd : lua.Table.AnyTable;

	/**
		 Deep compare values for equality
		
		 Tables are compared recursively unless they both provide the `eq` metamethod.
		 All other types are compared using the equality `==` operator.
		 Cyclic tables are supported.
		
		@*param* `a` — First value
		
		@*param* `b` — Second value
		
		@*return* — `true` if values are equals, else `false`
	**/
	static function deep_equal(a:Any, b:Any):Bool;

	/**
		 Returns a deep copy of the given object. Non-table objects are copied as
		 in a typical Lua assignment, whereas table objects are copied recursively.
		 Functions are naively copied, so functions in the copied table point to the
		 same functions as those in the input table. Userdata and threads are not
		 copied and will throw an error.
		
		 Note: `noref=true` is much more performant on tables with unique table
		 fields, while `noref=false` is more performant on tables that reuse table
		 fields.
		
		@*param* `orig` — Table to copy
		
		 When `false` (default) a contained table is only copied once and all
		 references point to this single copy. When `true` every occurrence of a
		 table results in a new copy. This also means that a cyclic reference can
		 cause `deepcopy()` to fail.
		
		@*return* `Table` — of copied keys and (nested) values.
	**/
	static function deepcopy<T:(lua.Table.AnyTable)>(orig:T, ?noref:Bool):T;

	/**
		 Creates a table whose missing keys are provided by {createfn} (like Python's "defaultdict").
		
		 If {createfn} is `nil` it defaults to defaulttable() itself, so accessing nested keys creates
		 nested tables:
		
		 ```lua
		 local a = vim.defaulttable()
		 a.b.c = 1
		 ```
		
		@*param* `createfn` — Provides the value for a missing `key`.
		
		@*return* — Empty table with `__index` metamethod.
	**/
	static function defaulttable(?createfn:(key:Any) -> Any):lua.Table.AnyTable;

	/**
		 Defers calling {fn} until {timeout} ms passes.
		
		 Use to do a one-shot timer that calls {fn}.
		 Note: The {fn} is |schedule|d automatically, so API functions are safe to call.
		
		@*param* `fn` — Callback to call once `timeout` expires
		
		@*param* `timeout` — Number of milliseconds to wait before calling `fn`
		
		@*return* `timer` — luv timer object
	**/
	static function defer_fn(fn:haxe.Constraints.Function, timeout:Int):nvim.type.uv.UvTimerT;

	/**
		 Shows a deprecation message to the user.
		
		@*param* `name` — Deprecated feature (function, API, etc.).
		
		@*param* `alternative` — Suggested alternative feature.
		
		@*param* `version` — Version when the deprecated function will be removed.
		
		@*param* `plugin` — Name of the plugin that owns the deprecated feature.
		
		                              Defaults to "Nvim".
		
		@*param* `backtrace` — Prints backtrace. Defaults to true.
		
		
		@*return* — Deprecation message, or nil if no message was shown.
	**/
	static function deprecate(name:String, alternative:Null<String>, version:String, ?plugin:Null<String>, ?backtrace:Null<Bool>):Null<String>;

	static var diagnostic : nvim.vim.Diagnostic;

	@:native("diff")
	private static function __diff(a:String, b:String, ?opts:nvim.type.vim.text.diff.Opts):Null<haxe.extern.EitherType<String, lua.Table<Int, lua.Table<Int, Int>>>>;

	/**
		 Renamed to `vim.text.diff`, remove at Nvim 1.0
		
		@*param* `a` — First string to compare
		
		@*param* `b` — Second string to compare
		
		@*return* — See {opts.result_type}. `nil` if {opts.on_hunk} is given.
	**/
	@:deprecated
	inline static function diff(a:String, b:String, ?opts:nvim.type.vim.text.diff.Opts):Null<haxe.extern.EitherType<String, lua.Table<Int, lua.Table<Int, Int>>>> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.text.diff.Opts> = opts;
		return __diff(a, b, opts);
	}

	/**
		 Creates a special empty table (marked with a metatable), which Nvim
		 converts to an empty dictionary when translating Lua values to Vimscript
		 or API types. Nvim by default converts an empty table `{}` without this
		 metatable to an list/array.
		
		 Note: If numeric keys are present in the table, Nvim ignores the metatable
		 marker and converts the dict to a list/array anyway.
	**/
	static function empty_dict():lua.Table.AnyTable;

	/**
		 Tests if `s` ends with `suffix`.
		
		@*param* `s` — String
		
		@*param* `suffix` — Suffix to match
		
		@*return* — `true` if `suffix` is a suffix of `s`
	**/
	static function endswith(s:String, suffix:String):Bool;

	/**
		 Gets or sets environment variables in the current editor process. See |expand-env| and
		 |:let-environment| for the Vimscript behavior. Invalid or unset key returns `nil`.
		
		 Example:
		
		 ```lua
		 vim.env.FOO = 'bar'
		 print(vim.env.TERM)
		 ```
	**/
	static var env : lua.Table.AnyTable;

	static var filetype : nvim.vim.Filetype;

	/**
		 vim.fn.{func}(...)
	**/
	static var fn : nvim.vim.Fn;

	static var fs : nvim.vim.Fs;

	static var func : nvim.vim.Func;

	static private function funcref(viml_func_name:Any):Dynamic;

	static var g : haxe.extern.EitherType<nvim.type.vim.G, lua.Table.AnyTable>;

	static var glob : nvim.vim.Glob;

	/**
		 Gets or sets global |options|. Like `:setglobal`. Invalid key is an error.
		
		 Note: unlike |vim.o|, this accesses the global option value and thus is mostly useful
		 with |global-local| options.
		
		 Example:
		
		 ```lua
		 vim.go.cmdheight = 4
		 print(vim.go.columns)
		 print(vim.go.bar)     -- error: invalid key
		 ```
	**/
	static var go : nvim.vim.Go;

	@:native("gsplit")
	private static function __gsplit(s:String, sep:String, ?opts:nvim.type.vim.gsplit.Opts):() -> Null<String>;

	/**
		 Gets an |iterator| that splits a string at each instance of a separator, in "lazy" fashion
		 (as opposed to |vim.split()| which is "eager").
		
		 Example:
		
		 ```lua
		 for s in vim.gsplit(':aa::b:', ':', {plain=true}) do
		   print(s)
		 end
		 ```
		
		 If you want to also inspect the separator itself (instead of discarding it), use
		 |string.gmatch()|. Example:
		
		 ```lua
		 for word, num in ('foo111bar222'):gmatch('([^0-9]*)(%d*)') do
		   print(('word: %s num: %s'):format(word, num))
		 end
		 ```
		
		 @see |string.gmatch()|
		 @see |vim.split()|
		 @see |lua-pattern|s
		
		@*param* `s` — String to split
		
		@*param* `sep` — Separator or pattern
		
		@*param* `opts` — Keyword arguments |kwargs|:
		
		@*return* — : Iterator over the split components
		
		See:
		  * ~https~ ://www.lua.org/pil/20.2.html
		  * ~http~ ://lua-users.org/wiki/StringLibraryTutorial
	**/
	inline static function gsplit(s:String, sep:String, ?opts:nvim.type.vim.gsplit.Opts):() -> Null<String> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.gsplit.Opts> = opts;
		return __gsplit(s, sep, opts);
	}

	static var health : nvim.vim.Health;

	/**
		 Deprecated. Remove at Nvim 2.0
	**/
	static var highlight : lua.Table.AnyTable;

	static var hl : nvim.vim.Hl;

	/**
		 The result is a String, which is the text {str} converted from
		 encoding {from} to encoding {to}. When the conversion fails `nil` is
		 returned.  When some characters could not be converted they
		 are replaced with "?".
		 The encoding names are whatever the iconv() library function
		 can accept, see ":Man 3 iconv".
		
		@*param* `str` — Text to convert
		
		@*param* `from` — Encoding of {str}
		
		@*param* `to` — Target encoding
		
		@*return* — : Converted string if conversion succeeds, `nil` otherwise.
	**/
	static function iconv(str:String, from:String, to:String, opts:Any):Null<String>;

	/**
		 Returns true if the code is executing as part of a "fast" event handler,
		 where most of the API is disabled. These are low-level events (e.g.
		 |lua-loop-callbacks|) which can be invoked whenever Nvim polls for input.
		 When this is `false` most API functions are callable (but may be subject
		 to other restrictions such as |textlock|).
	**/
	static function in_fast_event():Dynamic;

	@:native("inspect")
	private static function __inspect(x:Any, ?opts:nvim.type.vim.inspect.Opts):String;

	/**
		 Gets a human-readable representation of the given object.
		
		See:
		  * ~https~ ://github.com/kikito/inspect.lua
		  * ~https~ ://github.com/mpeterv/vinspect
	**/
	inline static function inspect(x:Any, ?opts:nvim.type.vim.inspect.Opts):String {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.inspect.Opts> = opts;
		return __inspect(x, opts);
	}

	@:native("inspect_pos")
	private static function __inspect_pos(?buf:Int, ?row:Int, ?col:Int, ?filter:nvim.type.vim._inspector.Filter):{ var treesitter : lua.Table.AnyTable; var syntax : lua.Table.AnyTable; var extmarks : lua.Table.AnyTable; var semantic_tokens : lua.Table.AnyTable; var buffer : Int; var col : Int; var row : Int; };

	/**
		Get all the items at a given buffer position.
		
		Can also be pretty-printed with `:Inspect!`. [:Inspect!](file:///usr/local/share/nvim/runtime/lua/vim)
		
		@*param* `buf` — defaults to the current buffer
		
		@*param* `row` — row to inspect, 0-based. Defaults to the row of the current cursor
		
		@*param* `col` — col to inspect, 0-based. Defaults to the col of the current cursor
		
		@*param* `filter` — Table with key-value pairs to filter the items
		
		@*return* — (table) a table with the following key-value pairs. Items are in "traversal order":
		
		               - treesitter: a list of treesitter captures
		               - syntax: a list of syntax groups
		               - semantic_tokens: a list of semantic tokens
		               - extmarks: a list of extmarks
		               - buffer: the buffer used to get the items
		               - row: the row used to get the items
		               - col: the col used to get the items
	**/
	inline static function inspect_pos(?buf:Int, ?row:Int, ?col:Int, ?filter:nvim.type.vim._inspector.Filter):{ var treesitter : lua.Table.AnyTable; var syntax : lua.Table.AnyTable; var extmarks : lua.Table.AnyTable; var semantic_tokens : lua.Table.AnyTable; var buffer : Int; var col : Int; var row : Int; } {
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim._inspector.Filter> = filter;
		return __inspect_pos(buf, row, col, filter);
	}

	/**
		 Returns true if object `f` can be called as a function.
		
		@*param* `f` — Any object
		
		@*return* — `true` if `f` is callable, else `false`
	**/
	static function is_callable(?f:Any):Bool;

	/**
		 Tests if `t` is an "array": a table indexed _only_ by integers (potentially non-contiguous).
		
		 If the indexes start from 1 and are contiguous then the array is also a list. |vim.islist()|
		
		 Empty table `{}` is an array, unless it was created by |vim.empty_dict()| or returned as
		 a dict-like |API| or Vimscript result, for example from |rpcrequest()| or |vim.fn|.
		
		
		@*return* — `true` if array-like table, else `false`.
		
		See: ~https~ ://github.com/openresty/luajit2#tableisarray
	**/
	static function isarray(?t:Any):Bool;

	/**
		 Tests if `t` is a "list": a table indexed _only_ by contiguous integers starting from 1 (what
		 |lua-length| calls a "regular array").
		
		 Empty table `{}` is a list, unless it was created by |vim.empty_dict()| or returned as
		 a dict-like |API| or Vimscript result, for example from |rpcrequest()| or |vim.fn|.
		
		
		@*return* — `true` if list-like table, else `false`.
	**/
	static function islist(?t:Any):Bool;

	static var iter : nvim.type.IterMod;

	static var json : nvim.vim.Json;

	/**
		 Translates keycodes.
		
		 Example:
		
		 ```lua
		 local k = vim.keycode
		 vim.g.mapleader = k'<bs>'
		 ```
		
		@*param* `str` — String to be converted.
		
		 @see |nvim_replace_termcodes()|
	**/
	static function keycode(str:String):String;

	static var keymap : nvim.vim.Keymap;

	static var list : nvim.vim.List;

	@:native("list_contains")
	private static function __list_contains(t:lua.Table.AnyTable, value:Any):Bool;

	/**
		 Checks if a list-like table (integer keys without gaps) contains `value`.
		
		
		@*param* `t` — Table to check (must be list-like, not validated)
		
		@*param* `value` — Value to compare
		
		@*return* — `true` if `t` contains `value`
	**/
	inline static function list_contains(t:lua.Table.AnyTable, value:Any):Bool {
		final t:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = t;
		return __list_contains(t, value);
	}

	@:native("list_extend")
	private static function __list_extend<T:(lua.Table.AnyTable)>(dst:T, src:lua.Table.AnyTable, ?start:Int, ?finish:Int):T;

	/**
		 Extends a list-like table with the values of another list-like table.
		
		 NOTE: This mutates dst!
		
		
		@*param* `dst` — List which will be modified and appended to
		
		@*param* `src` — List from which values will be inserted
		
		@*param* `start` — Start index on src. Defaults to 1
		
		@*param* `finish` — Final index on src. Defaults to `#src`
	**/
	inline static function list_extend<T:(lua.Table.AnyTable)>(dst:T, src:lua.Table.AnyTable, ?start:Int, ?finish:Int):T {
		final src:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = src;
		return __list_extend(dst, src, start, finish);
	}

	@:native("list_slice")
	private static function __list_slice<T>(list:lua.Table<Int, T>, ?start:Null<Int>, ?finish:Null<Int>):lua.Table<Int, T>;

	/**
		 Creates a copy of a table containing only elements from start to end (inclusive)
		
		@*param* `list` — Table
		
		@*param* `start` — Start range of slice
		
		@*param* `finish` — End range of slice
		
		@*return* `Copy` — of table sliced from start to finish (inclusive)
	**/
	inline static function list_slice<T>(list:Array<T>, ?start:Null<Int>, ?finish:Null<Int>):lua.Table<Int, T> {
		final list:nvim.helper.Native.LuaArray<T> = list;
		return __list_slice(list, start, finish);
	}

	static var loader : nvim.vim.Loader;

	/**
		 @nodoc
	**/
	static var log : nvim.vim.Log;

	/**
		 Remove at Nvim 1.0
	**/
	@:deprecated
	static var loop : nvim.type.Uv;

	static var lpeg : nvim.vim.Lpeg;

	static var lsp : nvim.vim.Lsp;

	/**
		 Omnifunc for completing Lua values from the runtime Lua interpreter,
		 similar to the builtin completion for the `:lua` command.
		
		 Activate using `set omnifunc=v:lua.vim.lua_omnifunc` in a Lua buffer.
		
		```lua
		find_start:
		    | 1
		    | 0
		```
	**/
	static function lua_omnifunc(find_start:Int, _:Any):haxe.extern.EitherType<Int, lua.Table<Int, Any>>;

	static var mpack : nvim.vim.Mpack;

	static var net : nvim.vim.Net;

	/**
		 Displays a notification to the user.
		
		 This function can be overridden by plugins to display notifications using
		 a custom provider (such as the system notification provider). By default,
		 writes to |:messages|.
		
		@*param* `msg` — Content of the notification to show to the user.
		
		@*param* `level` — One of the values from |vim.log.levels|.
		
		@*param* `opts` — Optional parameters. Unused by default.
		
		 luacheck: no unused args
	**/
	static function notify(msg:String, ?level:Null<Int>, ?opts:Null<lua.Table.AnyTable>):Dynamic;

	/**
		 Displays a notification only one time.
		
		 Like |vim.notify()|, but subsequent calls with the same message will not
		 display a notification.
		
		@*param* `msg` — Content of the notification to show to the user.
		
		@*param* `level` — One of the values from |vim.log.levels|.
		
		@*param* `opts` — Optional parameters. Unused by default.
		
		@*return* `true` — if message was displayed, else false
	**/
	static function notify_once(msg:String, ?level:Null<Int>, ?opts:Null<lua.Table.AnyTable>):Bool;

	/**
		 Gets or sets |options|. Works like `:set`, so buffer/window-scoped options target the current
		 buffer/window. Invalid key is an error.
		
		 Example:
		
		 ```lua
		 vim.o.cmdheight = 4
		 print(vim.o.columns)
		 print(vim.o.foo)     -- error: invalid key
		 ```
	**/
	static var o : nvim.vim.O;

	@:native("on_key")
	private static function __on_key(?fn:Null<(key:String, typed:String) -> Null<String>>, ?ns_id:Int, ?opts:lua.Table.AnyTable):Int;

	/**
		 Adds Lua function {fn} with namespace id {ns_id} as a listener to every,
		 yes every, input key.
		
		 The Nvim command-line option |-w| is related but does not support callbacks
		 and cannot be toggled dynamically.
		
		           it won't be invoked for those keys.
		
		@*param* `fn` — Function invoked for every input key,
		
		          after mappings have been applied but before further processing. Arguments
		          {key} and {typed} are raw keycodes, where {key} is the key after mappings
		          are applied, and {typed} is the key(s) before mappings are applied.
		          {typed} may be empty if {key} is produced by non-typed key(s) or by the
		          same typed key(s) that produced a previous {key}.
		          If {fn} returns an empty string, {key} is discarded/ignored, and if {key}
		          is [<Cmd>] then the "[<Cmd>]…[<CR>]" sequence is discarded as a whole.
		          When {fn} is `nil`, the callback associated with namespace {ns_id} is removed.
		
		@*param* `ns_id` — Namespace ID. If nil or 0, generates and returns a
		
		                      new |nvim_create_namespace()| id.
		
		@*param* `opts` — Optional parameters
		
		
		
		@*return* `Namespace` — id associated with {fn}. Or count of all callbacks
		
		if on_key() is called without arguments.
	**/
	inline static function on_key(?fn:Null<(key:String, typed:String) -> Null<String>>, ?ns_id:Int, ?opts:lua.Table.AnyTable):Int {
		final opts:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = opts;
		return __on_key(fn, ns_id, opts);
	}

	/**
		 @nodoc
	**/
	static var opt : lua.Table.AnyTable;

	/**
		 @nodoc
	**/
	static var opt_global : lua.Table.AnyTable;

	/**
		 @nodoc
	**/
	static var opt_local : lua.Table.AnyTable;

	static var pack : nvim.vim.Pack;

	@:native("paste")
	private static function __paste(lines:lua.Table<Int, String>, phase:Int):Bool;

	/**
		 Paste handler, invoked by |nvim_paste()|.
		
		 Note: This is provided only as a "hook", don't call it directly; call |nvim_paste()| instead,
		 which arranges redo (dot-repeat) and invokes `vim.paste`.
		
		 Example: To remove ANSI color codes when pasting:
		
		 ```lua
		 vim.paste = (function(overridden)
		   return function(lines, phase)
		     for i,line in ipairs(lines) do
		       -- Scrub ANSI color codes from paste input.
		       lines[i] = line:gsub('\27%[[0-9;mK]+', '')
		     end
		     return overridden(lines, phase)
		   end
		 end)(vim.paste)
		 ```
		
		
		@*param* `lines` — |readfile()|-style list of lines to paste. |channel-lines|
		
		@*param* `phase` — -1: "non-streaming" paste: the call contains all lines.
		
		              If paste is "streamed", `phase` indicates the stream state:
		                - 1: starts the paste (exactly once)
		                - 2: continues the paste (zero or more times)
		                - 3: ends the paste (exactly once)
		
		@*return* `result` — false if client should cancel the paste.
		
		```lua
		phase:
		    | -1
		    | 1
		    | 2
		    | 3
		```
	**/
	inline static function paste(lines:Array<String>, phase:Int):Bool {
		final lines:nvim.helper.Native.LuaArray<String> = lines;
		return __paste(lines, phase);
	}

	/**
		 Escapes magic chars in |lua-pattern|s.
		
		@*param* `s` — String to escape
		
		@*return* — %-escaped pattern string
		
		See: ~https~ ://github.com/rxi/lume
	**/
	static function pesc(s:String):String;

	/**
		 Represents a well-defined position.
		
		 A |vim.Pos| object contains the {row} and {col} coordinates of a position.
		 To create a new |vim.Pos| object, call `vim.pos()`.
		
		 Example:
		 ```lua
		 local pos1 = vim.pos(0, 3, 5)
		 local pos2 = vim.pos(0, 4, 0)
		
		 -- Operators are overloaded for comparing two `vim.Pos` objects.
		 if pos1 < pos2 then
		   print("pos1 comes before pos2")
		 end
		
		 if pos1 ~= pos2 then
		   print("pos1 and pos2 are different positions")
		 end
		 ```
		
		 It may include optional fields that enable additional capabilities,
		 such as format conversions.
		
	**/
	static var pos : haxe.extern.EitherType<(buf:Int, row:Int, col:Int) -> nvim.type.vim.Pos, nvim.type.vim.Pos>;

	/**
		 "Pretty prints" the given arguments and returns them unmodified.
		
		 Example:
		
		 ```lua
		 local hl_normal = vim.print(vim.api.nvim_get_hl(0, { name = 'Normal' }))
		 ```
		
		 @see |vim.inspect()|
		 @see |:=|
		
		@*return* — given arguments.
	**/
	static function print(___:haxe.Rest<Any>):Any;

	static var provider : nvim.vim.Provider;

	/**
		 Represents a range. Call `vim.range()` to create a new range.
		
		 A range contains a start and end position (see |vim.Pos|). The end position is exclusive.
		 Positions must have the same optional fields.
		
		 May include optional fields that enable additional capabilities, such as format conversions.
		
		 Example:
		 ```lua
		 local pos1 = vim.pos(0, 3, 5)
		 local pos2 = vim.pos(0, 4, 0)
		
		 -- Create a range from two positions.
		 local range1 = vim.range(pos1, pos2)
		 -- Or create a range from four integers representing start and end positions.
		 local range2 = vim.range(0, 3, 5, 4, 0)
		
		 -- Because `vim.Range` is end exclusive, `range1` and `range2` both represent
		 -- a range starting at the row 3, column 5 and ending at where the row 3 ends
		 -- (including the newline at the end of line 3).
		
		 -- Operators are overloaded for comparing two `vim.Pos` objects.
		 if range1 == range2 then
		   print("range1 and range2 are the same range")
		 end
		 ```
		
	**/
	static var range : haxe.extern.EitherType<(buf:Int, start_row:Int, start_col:Int, end_row:Int, end_col:Int) -> nvim.type.vim.Range, haxe.extern.EitherType<(start:nvim.type.vim.Pos, end_:nvim.type.vim.Pos) -> nvim.type.vim.Range, nvim.type.vim.Range>>;

	static var re : nvim.vim.Re;

	/**
		 Parses the Vim regex `re` and returns a regex object. Regexes are "magic" and case-sensitive by
		 default, regardless of 'magic' and 'ignorecase'. They can be controlled with flags, see |/magic|
		 and |/ignorecase|.
	**/
	static function regex(re:String):nvim.type.vim.Regex;

	/**
		 Gets a dict of line segment ("chunk") positions for the region from `pos1` to `pos2`.
		
		 Input and output positions are byte positions, (0,0)-indexed. "End of line" column
		 position (for example, |linewise| visual selection) is returned as |v:maxcol| (big number).
		
		@*param* `bufnr` — Buffer number, or 0 for current buffer
		
		@*param* `pos1` — Start of region as a (line, column) tuple or |getpos()|-compatible string
		
		@*param* `pos2` — End of region as a (line, column) tuple or |getpos()|-compatible string
		
		@*param* `regtype` — [setreg()]-style selection type
		
		@*param* `inclusive` — Controls whether the ending column is inclusive (see also 'selection').
		
		@*return* `region` — Dict of the form `{linenr = {startcol,endcol}}`. `endcol` is exclusive, and
		
		whole lines are returned as `{startcol,endcol} = {0,-1}`.
	**/
	@:deprecated
	static function region(bufnr:Int, pos1:haxe.extern.EitherType<String, lua.Table<Int, Int>>, pos2:haxe.extern.EitherType<String, lua.Table<Int, Int>>, regtype:String, inclusive:Bool):lua.Table.AnyTable;

	/**
		 Create a ring buffer limited to a maximal number of items.
		 Once the buffer is full, adding a new entry overrides the oldest entry.
		
		 ```lua
		 local ringbuf = vim.ringbuf(4)
		 ringbuf:push("a")
		 ringbuf:push("b")
		 ringbuf:push("c")
		 ringbuf:push("d")
		 ringbuf:push("e")    -- overrides "a"
		 print(ringbuf:pop()) -- returns "b"
		 print(ringbuf:pop()) -- returns "c"
		
		 -- Can be used as iterator. Pops remaining items:
		 for val in ringbuf do
		   print(val)
		 end
		 ```
		
		 Returns a Ringbuf instance with the following methods:
		
		 - |Ringbuf:push()|
		 - |Ringbuf:pop()|
		 - |Ringbuf:peek()|
		 - |Ringbuf:clear()|
	**/
	static function ringbuf(size:Int):nvim.type.vim.Ringbuf;

	/**
		 Sends {event} to {channel} via |RPC| and returns immediately. If {channel}
		 is 0, the event is broadcast to all channels.
		
		 This function also works in a fast callback |lua-loop-callbacks|.
	**/
	static function rpcnotify(channel:Int, method:String, ___:haxe.Rest<Any>):Dynamic;

	/**
		 Invokes |RPC| `method` on `channel` and blocks until a response is received.
		
		 Note: Msgpack NIL values in the response are represented as |vim.NIL|.
		
		 Example: see [nvim_exec_lua()]
	**/
	static function rpcrequest(channel:Int, method:String, ___:haxe.Rest<Any>):Dynamic;

	@:native("schedule")
	private static function __schedule(fn:() -> Dynamic):nvim.helper.Multireturn<nvim.helper.Nothing, Null<String>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Schedules {fn} to be invoked soon by the main event-loop. Useful
		 to avoid |textlock| or other temporary restrictions.
		
		@*return* `result`
		
		@*return* `err` — Error message if scheduling failed, `nil` otherwise.
	**/
	inline static function schedule(fn:() -> Dynamic):nvim.helper.Multireturn.Return2<nvim.helper.Nothing, Null<String>> {
		return __schedule(fn);
	}

	/**
		 Returns a function which calls {fn} via |vim.schedule()|.
		
		 The returned function passes all arguments to {fn}.
		
		 Example:
		
		 ```lua
		 function notify_readable(_err, readable)
		   vim.notify("readable? " .. tostring(readable))
		 end
		 vim.uv.fs_access(vim.fn.stdpath("config"), "R", vim.schedule_wrap(notify_readable))
		 ```
	**/
	static function schedule_wrap(fn:haxe.Constraints.Function):haxe.Constraints.Function;

	static var secure : nvim.vim.Secure;

	@:native("show_pos")
	private static function __show_pos(?buf:Int, ?row:Int, ?col:Int, ?filter:nvim.type.vim._inspector.Filter):Dynamic;

	/**
		Show all the items at a given buffer position.
		
		Can also be shown with `:Inspect`. [:Inspect](file:///usr/local/share/nvim/runtime/lua/vim)
		
		Example: To bind this function to the vim-scriptease
		inspired `zS` in Normal mode:
		
		```lua
		vim.keymap.set('n', 'zS', vim.show_pos)
		```
		
		@*param* `buf` — defaults to the current buffer
		
		@*param* `row` — row to inspect, 0-based. Defaults to the row of the current cursor
		
		@*param* `col` — col to inspect, 0-based. Defaults to the col of the current cursor
	**/
	inline static function show_pos(?buf:Int, ?row:Int, ?col:Int, ?filter:nvim.type.vim._inspector.Filter):Dynamic {
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim._inspector.Filter> = filter;
		return __show_pos(buf, row, col, filter);
	}

	static var snippet : nvim.vim.Snippet;

	@:native("spairs")
	private static function __spairs<T:(lua.Table.AnyTable), K, V>(t:T):nvim.helper.Multireturn<(table:lua.Table<K, V>, ?index:K) -> nvim.helper.Multireturn<K, V, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>, T, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Enumerates key-value pairs of a table, ordered by key.
		
		
		@*param* `t` — Dict-like table
		
		@*return* — |for-in| iterator over sorted keys and their values
		
		@*return*
		
		See: ~Based~ on https://github.com/premake/premake-core/blob/master/src/base/table.lua
	**/
	inline static function spairs<T:(lua.Table.AnyTable), K, V>(t:T):nvim.helper.Multireturn.Return2<(table:lua.Table<K, V>, ?index:K) -> nvim.helper.Multireturn<K, V, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>, T> {
		return __spairs(t);
	}

	@:native("split")
	private static function __split(s:String, sep:String, ?opts:nvim.type.vim.gsplit.Opts):lua.Table<Int, String>;

	/**
		 Splits a string at each instance of a separator and returns the result as a table (unlike
		 |vim.gsplit()|).
		
		 Examples:
		
		 ```lua
		 split(":aa::b:", ":")                   --> {'','aa','','b',''}
		 split("axaby", "ab?")                   --> {'','x','y'}
		 split("x*yz*o", "*", {plain=true})      --> {'x','yz','o'}
		 split("|x|y|z|", "|", {trimempty=true}) --> {'x', 'y', 'z'}
		 ```
		
		
		@*param* `s` — String to split
		
		@*param* `sep` — Separator or pattern
		
		@*param* `opts` — Keyword arguments |kwargs|:
		
		@*return* — : List of split components
	**/
	inline static function split(s:String, sep:String, ?opts:nvim.type.vim.gsplit.Opts):lua.Table<Int, String> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.gsplit.Opts> = opts;
		return __split(s, sep, opts);
	}

	/**
		 Tests if `s` starts with `prefix`.
		
		@*param* `s` — String
		
		@*param* `prefix` — Prefix to match
		
		@*return* — `true` if `prefix` is a prefix of `s`
	**/
	static function startswith(s:String, prefix:String):Bool;

	/**
		 Convert UTF-32, UTF-16 or UTF-8 {index} to byte index.
		 If {strict_indexing} is false
		 then an out of range index will return byte length
		 instead of throwing an error.
		
		 Invalid UTF-8 and NUL is treated like in |vim.str_utfindex()|.
		 An {index} in the middle of a UTF-16 sequence is rounded upwards to
		 the end of that sequence.
		
		@*param* `strict_indexing` — default: true
		
		```lua
		encoding:
		    | "utf-8"
		    | "utf-16"
		    | "utf-32"
		```
	**/
	static function str_byteindex(s:String, encoding:String, index:Int, ?strict_indexing:Bool):Int;

	/**
		 Gets the distance (in bytes) from the last byte of the codepoint (character) that {index} points
		 to.
		
		 Examples:
		
		 ```lua
		 -- The character 'æ' is stored as the bytes '\xc3\xa6' (using UTF-8)
		
		 -- Returns 0 because the index is pointing at the last byte of a character
		 vim.str_utf_end('æ', 2)
		
		 -- Returns 1 because the index is pointing at the penultimate byte of a character
		 vim.str_utf_end('æ', 1)
		 ```
	**/
	static function str_utf_end(str:String, index:Int):Int;

	/**
		 Gets a list of the starting byte positions of each UTF-8 codepoint in the given string.
		
		 Embedded NUL bytes are treated as terminating the string.
	**/
	static function str_utf_pos(str:String):lua.Table<Int, Int>;

	/**
		 Gets the distance (in bytes) from the starting byte of the codepoint (character) that {index}
		 points to.
		
		 The result can be added to {index} to get the starting byte of a character.
		
		 Examples:
		
		 ```lua
		 -- The character 'æ' is stored as the bytes '\xc3\xa6' (using UTF-8)
		
		 -- Returns 0 because the index is pointing at the first byte of a character
		 vim.str_utf_start('æ', 1)
		
		 -- Returns -1 because the index is pointing at the second byte of a character
		 vim.str_utf_start('æ', 2)
		 ```
	**/
	static function str_utf_start(str:String, index:Int):Int;

	/**
		 Convert byte index to UTF-32, UTF-16 or UTF-8 indices. If {index} is not
		 supplied, the length of the string is used. All indices are zero-based.
		
		 If {strict_indexing} is false then an out of range index will return string
		 length instead of throwing an error.
		 Invalid UTF-8 bytes, and embedded surrogates are counted as one code point
		 each. An {index} in the middle of a UTF-8 sequence is rounded upwards to the end of
		 that sequence.
		
		@*param* `strict_indexing` — default: true
		
		```lua
		encoding:
		    | "utf-8"
		    | "utf-16"
		    | "utf-32"
		```
	**/
	static function str_utfindex(s:String, encoding:String, ?index:Int, ?strict_indexing:Bool):Int;

	/**
		 Compares strings case-insensitively.
		 if strings are
		 equal, {a} is greater than {b} or {a} is lesser than {b}, respectively.
		
		```lua
		return #1:
		    | 0
		    | 1
		    | -1
		```
	**/
	static function stricmp(a:String, b:String):Int;

	@:native("system")
	@:overload(function (cmd:lua.Table<Int, String>, on_exit:(out:nvim.type.vim.SystemCompleted) -> Dynamic) : nvim.type.vim.SystemObj {})
	private static function __system(cmd:lua.Table<Int, String>, ?opts:nvim.type.vim.SystemOpts, ?on_exit:(out:nvim.type.vim.SystemCompleted) -> Dynamic):nvim.type.vim.SystemObj;

	/**
		 Runs a system command or throws an error if {cmd} cannot be run.
		
		 The command runs directly (not in 'shell') so shell builtins such as "echo" in cmd.exe, cmdlets
		 in powershell, or "help" in bash, will not work unless you actually invoke a shell:
		 `vim.system({'bash', '-c', 'help'})`.
		
		 Examples:
		
		 ```lua
		 local on_exit = function(obj)
		   print(obj.code)
		   print(obj.signal)
		   print(obj.stdout)
		   print(obj.stderr)
		 end
		
		 -- Runs asynchronously:
		 vim.system({'echo', 'hello'}, { text = true }, on_exit)
		
		 -- Runs synchronously:
		 local obj = vim.system({'echo', 'hello'}, { text = true }):wait()
		 -- { code = 0, signal = 0, stdout = 'hello\n', stderr = '' }
		
		 ```
		
		 See |uv.spawn()| for more details. Note: unlike |uv.spawn()|, vim.system
		 throws an error if {cmd} cannot be run.
		
		@*param* `cmd` — Command to execute
		
		@*param* `on_exit` — Called when subprocess exits. When provided, the command runs
		
		   asynchronously. See return of SystemObj:wait().
	**/
	overload inline static function system(cmd:Array<String>, ?opts:nvim.type.vim.SystemOpts, ?on_exit:(out:nvim.type.vim.SystemCompleted) -> Dynamic):nvim.type.vim.SystemObj {
		final cmd:nvim.helper.Native.LuaArray<String> = cmd;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.SystemOpts> = opts;
		return __system(cmd, opts, on_exit);
	}

	/**
		 Runs a system command or throws an error if {cmd} cannot be run.
		
		 The command runs directly (not in 'shell') so shell builtins such as "echo" in cmd.exe, cmdlets
		 in powershell, or "help" in bash, will not work unless you actually invoke a shell:
		 `vim.system({'bash', '-c', 'help'})`.
		
		 Examples:
		
		 ```lua
		 local on_exit = function(obj)
		   print(obj.code)
		   print(obj.signal)
		   print(obj.stdout)
		   print(obj.stderr)
		 end
		
		 -- Runs asynchronously:
		 vim.system({'echo', 'hello'}, { text = true }, on_exit)
		
		 -- Runs synchronously:
		 local obj = vim.system({'echo', 'hello'}, { text = true }):wait()
		 -- { code = 0, signal = 0, stdout = 'hello\n', stderr = '' }
		
		 ```
		
		 See |uv.spawn()| for more details. Note: unlike |uv.spawn()|, vim.system
		 throws an error if {cmd} cannot be run.
		
		@*param* `cmd` — Command to execute
		
		@*param* `on_exit` — Called when subprocess exits. When provided, the command runs
		
		   asynchronously. See return of SystemObj:wait().
	**/
	overload inline static function system(cmd:Array<String>, on_exit:(out:nvim.type.vim.SystemCompleted) -> Dynamic):nvim.type.vim.SystemObj {
		final cmd:nvim.helper.Native.LuaArray<String> = cmd;
		return __system(cmd, on_exit);
	}

	static var t : nvim.type.vim.T;

	@:native("tbl_add_reverse_lookup")
	private static function __tbl_add_reverse_lookup(o:lua.Table.AnyTable):lua.Table.AnyTable;

	/**
		 Add the reverse lookup values to an existing table.
		 For example:
		 `tbl_add_reverse_lookup { A = 1 } == { [1] = 'A', A = 1 }`
		
		 Note that this *modifies* the input.
		
		@*param* `o` — Table to add the reverse to
	**/
	@:deprecated
	inline static function tbl_add_reverse_lookup(o:lua.Table.AnyTable):lua.Table.AnyTable {
		final o:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = o;
		return __tbl_add_reverse_lookup(o);
	}

	@:native("tbl_contains")
	private static function __tbl_contains(t:lua.Table.AnyTable, value:Any, ?opts:nvim.type.vim.tbl_contains.Opts):Bool;

	/**
		 Checks if a table contains a given value, specified either directly or via
		 a predicate that is checked for each value.
		
		 Example:
		
		 ```lua
		 vim.tbl_contains({ 'a', { 'b', 'c' } }, function(v)
		   return vim.deep_equal(v, { 'b', 'c' })
		 end, { predicate = true })
		 -- true
		 ```
		
		
		@*param* `t` — Table to check
		
		@*param* `value` — Value to compare or predicate function reference
		
		@*param* `opts` — Keyword arguments |kwargs|:
		
		@*return* — `true` if `t` contains `value`
	**/
	inline static function tbl_contains(t:lua.Table.AnyTable, value:Any, ?opts:nvim.type.vim.tbl_contains.Opts):Bool {
		final t:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = t;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.tbl_contains.Opts> = opts;
		return __tbl_contains(t, value, opts);
	}

	@:native("tbl_count")
	private static function __tbl_count(t:lua.Table.AnyTable):Int;

	/**
		 Counts the number of non-nil values in table `t`.
		
		 ```lua
		 vim.tbl_count({ a=1, b=2 })  --> 2
		 vim.tbl_count({ 1, 2 })      --> 2
		 ```
		
		@*param* `t` — Table
		
		@*return* — : Number of non-nil values in table
		
		See: ~https~ ://github.com/Tieske/Penlight/blob/master/lua/pl/tablex.lua
	**/
	inline static function tbl_count(t:lua.Table.AnyTable):Int {
		final t:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = t;
		return __tbl_count(t);
	}

	/**
		 Merges two or more tables recursively.
		
		 Only |lua-dict| tables are merged recursively; |lua-list| tables are treated as opaque values
		 (overwritten instead of merged). That is convenient for merging default/user configurations
		 where lists typically should not be merged together.
		
		 Example:
		 ```lua
		 -- Set `config.settings.…` without worrying about whether intermediate dicts exist.
		 local config = { settings = { tailwindCSS = { foo = 'bar' } } }
		 local merged = vim.tbl_deep_extend('force',
		   config,
		   { settings = { tailwindCSS = { experimental = { configFile = '/my/config.json' } } } }
		 )
		 vim.print(merged)
		 ```
		
		
		@*param* `behavior` — Decides what to do if a key is found in more than one map:
		
		      - "error": raise an error
		      - "force": use value from the rightmost map
		      - "keep":  use value from the leftmost map
		      - If a function, it receives the current key, the previous value in the currently merged table (if present), the current value and should
		        return the value for the given key in the merged table.
		
		@*param* `...` — Two or more tables
		
		@*return* — (table) Merged table
		
		```lua
		behavior:
		    | 'error'
		    | 'keep'
		    | 'force'
		```
	**/
	static function tbl_deep_extend<T1:(lua.Table.AnyTable), T2:(lua.Table.AnyTable)>(behavior:haxe.extern.EitherType<String, (key:Any, ?prev_value:Any, value:Any) -> Any>, ___:haxe.Rest<T2>):haxe.extern.EitherType<T1, T2>;

	/**
		 Merges two or more tables.
		
		
		@*param* `behavior` — Decides what to do if a key is found in more than one map:
		
		      - "error": raise an error
		      - "force": use value from the rightmost map
		      - "keep":  use value from the leftmost map
		      - If a function, it receives the current key, the previous value in the currently merged table (if present), the current value and should
		        return the value for the given key in the merged table.
		
		@*param* `...` — Two or more tables
		
		@*return* — : Merged table
		
		```lua
		behavior:
		    | 'error'
		    | 'keep'
		    | 'force'
		```
	**/
	static function tbl_extend(behavior:haxe.extern.EitherType<String, (key:Any, ?prev_value:Any, value:Any) -> Any>, ___:haxe.Rest<lua.Table.AnyTable>):lua.Table.AnyTable;

	/**
		 Filter a table using a predicate function
		
		@*param* `fn` — (function) Function
		
		@*param* `t` — (table) Table
		
		@*return* — : Table of filtered values
	**/
	static function tbl_filter<T>(fn:(value:T) -> Bool, t:lua.Table<Any, T>):lua.Table<Int, T>;

	@:native("tbl_flatten")
	private static function __tbl_flatten(t:lua.Table.AnyTable):lua.Table.AnyTable;

	/**
		 Creates a copy of a list-like table such that any nested tables are
		 "unrolled" and appended to the result.
		
		
		@*param* `t` — List-like table
		
		@*return* `Flattened` — copy of the given list-like table
		
		See: ~From~ https://github.com/premake/premake-core/blob/master/src/base/table.lua
	**/
	@:deprecated
	inline static function tbl_flatten(t:lua.Table.AnyTable):lua.Table.AnyTable {
		final t:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = t;
		return __tbl_flatten(t);
	}

	@:native("tbl_get")
	private static function __tbl_get(o:lua.Table.AnyTable, ___:haxe.Rest<Any>):Any;

	/**
		 Gets a (nested) value from table `o` given by a sequence of keys `...`, or `nil` if not found.
		
		 Note: To _set_ deeply nested keys, see |vim.tbl_deep_extend()|.
		
		 Example:
		 ```lua
		 local o = { a = { b = true } }
		 -- Get `o.a.b`.
		 vim.print(vim.tbl_get(o, 'a', 'b')) -- true
		 o.a = {}
		 vim.print(vim.tbl_get(o, 'a', 'b')) -- nil
		 ```
		
		
		@*param* `o` — Table to index
		
		@*param* `...` — Optional keys (0 or more, variadic) via which to index the table
		
		@*return* — Nested value indexed by key (if it exists), else nil
	**/
	inline static function tbl_get(o:lua.Table.AnyTable, ___:haxe.Rest<Any>):Any {
		final o:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = o;
		return __tbl_get(o, ...___);
	}

	@:native("tbl_isempty")
	private static function __tbl_isempty(t:lua.Table.AnyTable):Bool;

	/**
		 Checks if a table is empty.
		
		
		@*param* `t` — Table to check
		
		@*return* — `true` if `t` is empty
		
		See: ~https~ ://github.com/premake/premake-core/blob/master/src/base/table.lua
	**/
	inline static function tbl_isempty(t:lua.Table.AnyTable):Bool {
		final t:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = t;
		return __tbl_isempty(t);
	}

	@:deprecated
	static function tbl_islist(t:Any):Bool;

	/**
		 Return a list of all keys used in a table.
		 However, the order of the return table of keys is not guaranteed.
		
		
		@*param* `t` — (table) Table
		
		@*return* — : List of keys
		
		See: ~From~ https://github.com/premake/premake-core/blob/master/src/base/table.lua
	**/
	static function tbl_keys<T>(t:lua.Table<T, Any>):lua.Table<Int, T>;

	/**
		 Applies function `fn` to all values of table `t`, in `pairs()` iteration order (which is not
		 guaranteed to be stable, even when the data doesn't change).
		
		@*param* `fn` — Function
		
		@*param* `t` — Table
		
		@*return* — : Table of transformed values
	**/
	static function tbl_map<T>(fn:(value:T) -> Any, t:lua.Table<Any, T>):lua.Table.AnyTable;

	/**
		 Return a list of all values used in a table.
		 However, the order of the return table of values is not guaranteed.
		
		@*param* `t` — (table) Table
		
		@*return* — : List of values
	**/
	static function tbl_values<T>(t:lua.Table<Any, T>):lua.Table<Int, T>;

	static var text : nvim.vim.Text;

	static var treesitter : nvim.vim.Treesitter;

	/**
		 Trim whitespace (Lua pattern "%s") from both sides of a string.
		
		@*param* `s` — String to trim
		
		@*return* `String` — with whitespace removed from its beginning and end
		
		See: ~https~ ://www.lua.org/pil/20.2.html
	**/
	static function trim(s:String):String;

	static var ui : nvim.vim.Ui;

	/**
		 Subscribe to |ui-events|, similar to |nvim_ui_attach()| but receive events in a Lua callback.
		 Used to implement screen elements like popupmenu or message handling in Lua.
		
		 {callback} receives event name plus additional parameters. See |ui-popupmenu|
		 and the sections below for event format for respective events.
		
		 Callbacks for `msg_show` events originating from internal messages (as
		 opposed to events from commands or API calls) are executed in |api-fast|
		 context; showing the message needs to be scheduled.
		
		 Excessive errors inside the callback will result in forced detachment.
		
		 WARNING: This api is considered experimental.  Usability will vary for
		 different screen elements. In particular `ext_messages` behavior is subject
		 to further changes and usability improvements.  This is expected to be
		 used to handle messages when setting 'cmdheight' to zero (which is
		 likewise experimental).
		
		 Example (stub for a |ui-popupmenu| implementation):
		
		 ```lua
		 ns = vim.api.nvim_create_namespace('my_fancy_pum')
		
		 vim.ui_attach(ns, {ext_popupmenu=true}, function(event, ...)
		   if event == 'popupmenu_show' then
		     local items, selected, row, col, grid = ...
		     print('display pum ', #items)
		   elseif event == 'popupmenu_select' then
		     local selected = ...
		     print('selected', selected)
		   elseif event == 'popupmenu_hide' then
		     print('FIN')
		   end
		 end)
		 ```
		
		 @since 0
		
		@*param* `ns` — Namespace ID
		
		@*param* `opts` — Optional parameters.
		
		             - {ext_…}? (`boolean`) Any of |ui-ext-options|, if true
		               enable events for the respective UI element.
		             - {set_cmdheight}? (`boolean`) If false, avoid setting
		               'cmdheight' to 0 when `ext_messages` is enabled.
		
		@*param* `callback` — Function called for each UI event.
		
		                 A truthy return value signals to Nvim that the event is handled,
		                 in which case it is not propagated to remote UIs.
	**/
	static function ui_attach(ns:Int, opts:lua.Table<String, Any>, callback:(event:String, ___:haxe.Rest<Any>) -> Any):Dynamic;

	/**
		 Detach a callback previously attached with |vim.ui_attach()| for the
		 given namespace {ns}.
		
		@*param* `ns` — Namespace ID
	**/
	static function ui_detach(ns:Int):Dynamic;

	static function uri_from_bufnr(buf:Int):String;

	static function uri_from_fname(path:String):String;

	static function uri_to_bufnr(uri:String):Int;

	static function uri_to_fname(uri:String):String;

	static var uv : nvim.type.Uv;

	static var v : nvim.type.vim.V;

	@:native("validate")
	@:overload(function (name:String, val:Any, validator:nvim.type.vim.validate.Validator, message:String) : Dynamic {})
	@:overload(function (spec:lua.Table<String, lua.Table.AnyTable>) : Dynamic {})
	private static function __validate(name:String, value:Any, validator:nvim.type.vim.validate.Validator, ?optional:Bool, ?message:String):Dynamic;

	/**
		 Validate function arguments.
		
		 This function has two valid forms:
		
		 1. `vim.validate(name, value, validator[, optional][, message])`
		
		     Validates that argument {name} with value {value} satisfies
		     {validator}. If {optional} is given and is `true`, then {value} may be
		     `nil`. If {message} is given, then it is used as the expected type in the
		     error message.
		
		     Example:
		
		     ```lua
		       function vim.startswith(s, prefix)
		         vim.validate('s', s, 'string')
		         vim.validate('prefix', prefix, 'string')
		         -- ...
		       end
		     ```
		
		 2. `vim.validate(spec)` (deprecated)
		     where `spec` is of type
		    `table<string,[value:any, validator: vim.validate.Validator, optional_or_msg? : boolean|string]>)`
		
		     Validates a argument specification.
		     Specs are evaluated in alphanumeric order, until the first failure.
		
		     Example:
		
		     ```lua
		       function user.new(name, age, hobbies)
		         vim.validate{
		           name={name, 'string'},
		           age={age, 'number'},
		           hobbies={hobbies, 'table'},
		         }
		         -- ...
		       end
		     ```
		
		 Examples with explicit argument values (can be run directly):
		
		 ```lua
		 vim.validate('arg1', {'foo'}, 'table')
		    --> NOP (success)
		 vim.validate('arg2', 'foo', 'string')
		    --> NOP (success)
		
		 vim.validate('arg1', 1, 'table')
		    --> error('arg1: expected table, got number')
		
		 vim.validate('arg1', 3, function(a) return (a % 2) == 0 end, 'even number')
		    --> error('arg1: expected even number, got 3')
		 ```
		
		 If multiple types are valid they can be given as a list.
		
		 ```lua
		 vim.validate('arg1', {'foo'}, {'table', 'string'})
		 vim.validate('arg2', 'foo', {'table', 'string'})
		 -- NOP (success)
		
		 vim.validate('arg1', 1, {'string', 'table'})
		 -- error('arg1: expected string|table, got number')
		 ```
		
		 @note `validator` set to a value returned by |lua-type()| provides the
		 best performance.
		
		@*param* `name` — Argument name
		
		@*param* `value` — Argument value
		
		@*param* `validator` — :
		
		   - (`string|string[]`): Any value that can be returned from |lua-type()| in addition to
		     `'callable'`: `'boolean'`, `'callable'`, `'function'`, `'nil'`, `'number'`, `'string'`, `'table'`,
		     `'thread'`, `'userdata'`.
		   - (`fun(val:any): boolean, string?`) A function that returns a boolean and an optional
		     string message.
		
		@*param* `optional` — Parameter is optional (may be omitted or nil)
		
		@*param* `message` — message when validation fails
		
		---
		
		```lua
		validator:
		    | "nil"
		    | "number"
		    | "string"
		    | "boolean"
		    | "table"
		    | "function"
		    | "thread"
		    | "userdata"
		    | 'callable'
		```
	**/
	overload inline static function validate(name:String, value:Any, validator:nvim.type.vim.validate.Validator, ?optional:Bool, ?message:String):Dynamic {
		final validator:nvim.helper.Native.LuaObject<nvim.type.vim.validate.Validator> = validator;
		return __validate(name, value, validator, optional, message);
	}

	/**
		 Validate function arguments.
		
		 This function has two valid forms:
		
		 1. `vim.validate(name, value, validator[, optional][, message])`
		
		     Validates that argument {name} with value {value} satisfies
		     {validator}. If {optional} is given and is `true`, then {value} may be
		     `nil`. If {message} is given, then it is used as the expected type in the
		     error message.
		
		     Example:
		
		     ```lua
		       function vim.startswith(s, prefix)
		         vim.validate('s', s, 'string')
		         vim.validate('prefix', prefix, 'string')
		         -- ...
		       end
		     ```
		
		 2. `vim.validate(spec)` (deprecated)
		     where `spec` is of type
		    `table<string,[value:any, validator: vim.validate.Validator, optional_or_msg? : boolean|string]>)`
		
		     Validates a argument specification.
		     Specs are evaluated in alphanumeric order, until the first failure.
		
		     Example:
		
		     ```lua
		       function user.new(name, age, hobbies)
		         vim.validate{
		           name={name, 'string'},
		           age={age, 'number'},
		           hobbies={hobbies, 'table'},
		         }
		         -- ...
		       end
		     ```
		
		 Examples with explicit argument values (can be run directly):
		
		 ```lua
		 vim.validate('arg1', {'foo'}, 'table')
		    --> NOP (success)
		 vim.validate('arg2', 'foo', 'string')
		    --> NOP (success)
		
		 vim.validate('arg1', 1, 'table')
		    --> error('arg1: expected table, got number')
		
		 vim.validate('arg1', 3, function(a) return (a % 2) == 0 end, 'even number')
		    --> error('arg1: expected even number, got 3')
		 ```
		
		 If multiple types are valid they can be given as a list.
		
		 ```lua
		 vim.validate('arg1', {'foo'}, {'table', 'string'})
		 vim.validate('arg2', 'foo', {'table', 'string'})
		 -- NOP (success)
		
		 vim.validate('arg1', 1, {'string', 'table'})
		 -- error('arg1: expected string|table, got number')
		 ```
		
		 @note `validator` set to a value returned by |lua-type()| provides the
		 best performance.
		
		@*param* `name` — Argument name
		
		@*param* `value` — Argument value
		
		@*param* `validator` — :
		
		   - (`string|string[]`): Any value that can be returned from |lua-type()| in addition to
		     `'callable'`: `'boolean'`, `'callable'`, `'function'`, `'nil'`, `'number'`, `'string'`, `'table'`,
		     `'thread'`, `'userdata'`.
		   - (`fun(val:any): boolean, string?`) A function that returns a boolean and an optional
		     string message.
		
		@*param* `optional` — Parameter is optional (may be omitted or nil)
		
		@*param* `message` — message when validation fails
		
		---
		
		```lua
		validator:
		    | "nil"
		    | "number"
		    | "string"
		    | "boolean"
		    | "table"
		    | "function"
		    | "thread"
		    | "userdata"
		    | 'callable'
		```
	**/
	overload inline static function validate(name:String, val:Any, validator:nvim.type.vim.validate.Validator, message:String):Dynamic {
		final validator:nvim.helper.Native.LuaObject<nvim.type.vim.validate.Validator> = validator;
		return __validate(name, val, validator, message);
	}

	/**
		 Validate function arguments.
		
		 This function has two valid forms:
		
		 1. `vim.validate(name, value, validator[, optional][, message])`
		
		     Validates that argument {name} with value {value} satisfies
		     {validator}. If {optional} is given and is `true`, then {value} may be
		     `nil`. If {message} is given, then it is used as the expected type in the
		     error message.
		
		     Example:
		
		     ```lua
		       function vim.startswith(s, prefix)
		         vim.validate('s', s, 'string')
		         vim.validate('prefix', prefix, 'string')
		         -- ...
		       end
		     ```
		
		 2. `vim.validate(spec)` (deprecated)
		     where `spec` is of type
		    `table<string,[value:any, validator: vim.validate.Validator, optional_or_msg? : boolean|string]>)`
		
		     Validates a argument specification.
		     Specs are evaluated in alphanumeric order, until the first failure.
		
		     Example:
		
		     ```lua
		       function user.new(name, age, hobbies)
		         vim.validate{
		           name={name, 'string'},
		           age={age, 'number'},
		           hobbies={hobbies, 'table'},
		         }
		         -- ...
		       end
		     ```
		
		 Examples with explicit argument values (can be run directly):
		
		 ```lua
		 vim.validate('arg1', {'foo'}, 'table')
		    --> NOP (success)
		 vim.validate('arg2', 'foo', 'string')
		    --> NOP (success)
		
		 vim.validate('arg1', 1, 'table')
		    --> error('arg1: expected table, got number')
		
		 vim.validate('arg1', 3, function(a) return (a % 2) == 0 end, 'even number')
		    --> error('arg1: expected even number, got 3')
		 ```
		
		 If multiple types are valid they can be given as a list.
		
		 ```lua
		 vim.validate('arg1', {'foo'}, {'table', 'string'})
		 vim.validate('arg2', 'foo', {'table', 'string'})
		 -- NOP (success)
		
		 vim.validate('arg1', 1, {'string', 'table'})
		 -- error('arg1: expected string|table, got number')
		 ```
		
		 @note `validator` set to a value returned by |lua-type()| provides the
		 best performance.
		
		@*param* `name` — Argument name
		
		@*param* `value` — Argument value
		
		@*param* `validator` — :
		
		   - (`string|string[]`): Any value that can be returned from |lua-type()| in addition to
		     `'callable'`: `'boolean'`, `'callable'`, `'function'`, `'nil'`, `'number'`, `'string'`, `'table'`,
		     `'thread'`, `'userdata'`.
		   - (`fun(val:any): boolean, string?`) A function that returns a boolean and an optional
		     string message.
		
		@*param* `optional` — Parameter is optional (may be omitted or nil)
		
		@*param* `message` — message when validation fails
		
		---
		
		```lua
		validator:
		    | "nil"
		    | "number"
		    | "string"
		    | "boolean"
		    | "table"
		    | "function"
		    | "thread"
		    | "userdata"
		    | 'callable'
		```
	**/
	overload inline static function validate(spec:lua.Table<String, lua.Table.AnyTable>):Dynamic {
		return __validate(spec);
	}

	static var version : nvim.vim.Version;

	static var w : nvim.type.vim.W;

	@:native("wait")
	private static function __wait(time:Float, ?callback:() -> nvim.helper.Multireturn<Bool, Dynamic, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>, ?interval:Int, ?fast_only:Bool):nvim.helper.Multireturn<Bool, Null<Int>, Dynamic, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Waits up to `time` milliseconds, until `callback` returns `true` (success). Executes
		 `callback` immediately, then on user events, internal events, and approximately every
		 `interval` milliseconds (default 200). Returns all `callback` results on success.
		
		 Nvim processes other events while waiting.
		 Cannot be called during an |api-fast| event.
		
		 Examples:
		
		 ```lua
		 -- Wait for 100 ms, allowing other events to process.
		 vim.wait(100)
		
		 -- Wait up to 1000 ms or until `vim.g.foo` is true, at intervals of ~500 ms.
		 vim.wait(1000, function() return vim.g.foo end, 500)
		
		 -- Wait indefinitely until `vim.g.foo` is true, and get the callback results.
		 local ok, rv1, rv2, rv3 = vim.wait(math.huge, function()
		   return vim.g.foo, 'a', 42, { ok = { 'yes' } }
		 end)
		
		 -- Schedule a function to set a value in 100ms. This would wait 10s if blocked, but actually
		 -- only waits 100ms because `vim.wait` processes other events while waiting.
		 vim.defer_fn(function() vim.g.timer_result = true end, 100)
		 if vim.wait(10000, function() return vim.g.timer_result end) then
		   print('Only waiting a little bit of time!')
		 end
		 ```
		
		@*param* `time` — Number of milliseconds to wait. Must be non-negative number, any fractional
		
		 part is truncated.
		
		@*param* `callback` — Optional callback. Waits until {callback} returns true
		
		@*param* `interval` — (Approximate) number of milliseconds to wait between polls
		
		@*param* `fast_only` — If true, only |api-fast| events will be processed.
		
		     - If callback returns `true` before timeout: `true, nil, ...`
		     - On timeout: `false, -1`
		     - On interrupt: `false, -2`
		     - On error: the error is raised.
		
		```lua
		return #2:
		    | -1
		    | -2
		```
	**/
	inline static function wait(time:Float, ?callback:() -> nvim.helper.Multireturn<Bool, Dynamic, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>, ?interval:Int, ?fast_only:Bool):nvim.helper.Multireturn.Return3<Bool, Null<Int>, Dynamic> {
		return __wait(time, callback, interval, fast_only);
	}

	static var wo : haxe.extern.EitherType<{ var arab : Bool; var arabic : Bool; var breakindent : Bool; var breakindentopt : String; var bri : Bool; var briopt : String; var cc : String; var cocu : String; var cole : Int; var colorcolumn : String; var concealcursor : String; var conceallevel : Int; var crb : Bool; var cuc : Bool; var cul : Bool; var culopt : String; var cursorbind : Bool; var cursorcolumn : Bool; var cursorline : Bool; var cursorlineopt : String; var diff : Bool; var eiw : String; var eventignorewin : String; var fcs : String; var fdc : String; var fde : String; var fdi : String; var fdl : Int; var fdm : String; var fdn : Int; var fdt : String; var fen : Bool; var fillchars : String; var fml : Int; var fmr : String; var foldcolumn : String; var foldenable : Bool; var foldexpr : String; var foldignore : String; var foldlevel : Int; var foldmarker : String; var foldmethod : String; var foldminlines : Int; var foldnestmax : Int; var foldtext : String; var lbr : Bool; var lcs : String; var lhi : Int; var lhistory : Int; var linebreak : Bool; var list : Bool; var listchars : String; var nu : Bool; var number : Bool; var numberwidth : Int; var nuw : Int; var previewwindow : Bool; var pvw : Bool; var relativenumber : Bool; var rightleft : Bool; var rightleftcmd : String; var rl : Bool; var rlc : String; var rnu : Bool; var sbr : String; var scb : Bool; var scl : String; var scr : Int; var scroll : Int; var scrollbind : Bool; var scrolloff : Int; var showbreak : String; var sidescrolloff : Int; var signcolumn : String; var siso : Int; var smoothscroll : Bool; var sms : Bool; var so : Int; var spell : Bool; var statuscolumn : String; var statusline : String; var stc : String; var stl : String; var ve : String; var virtualedit : String; var wbr : String; var wfb : Bool; var wfh : Bool; var wfw : Bool; var winbar : String; var winbl : Int; var winblend : Int; var winfixbuf : Bool; var winfixheight : Bool; var winfixwidth : Bool; var winhighlight : String; var winhl : String; var wrap : Bool; }, nvim.type.vim.Wo>;

}