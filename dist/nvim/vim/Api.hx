package nvim.vim;

@:native("vim.api") extern class Api {
	/**
		 WARNING: This feature is experimental/unstable.
	**/
	static function nvim__buf_debug_extmarks(buf:Int, keys:Bool, dot:Bool):String;

	/**
		 WARNING: This feature is experimental/unstable.
	**/
	static function nvim__buf_stats(buf:Int):lua.Table.AnyTable;

	@:native("nvim__complete_set")
	private static function __nvim__complete_set(index:Int, opts:nvim.type.vim.api.keyset.CompleteSet):lua.Table.AnyTable;

	/**
		 WARNING: This feature is experimental/unstable.
		
		 Sets info for the completion item at the given index. If the info text was shown in a window,
		 returns the window and buffer ids, or empty dict if not shown.
		
		@*param* `index` — Completion candidate index
		
		@*param* `opts` — Optional parameters.
		
		 - info: (string) info text.
		
		@*return* — Dict containing these keys:
		
		 - winid: (number) floating window id
		 - bufnr: (number) buffer id in floating window
	**/
	inline static function nvim__complete_set(index:Int, opts:nvim.type.vim.api.keyset.CompleteSet):lua.Table.AnyTable {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.CompleteSet> = opts;
		return __nvim__complete_set(index, opts);
	}

	/**
		 WARNING: This feature is experimental/unstable.
	**/
	static function nvim__get_lib_dir():String;

	@:native("nvim__get_runtime")
	private static function __nvim__get_runtime(pat:lua.Table<Int, String>, all:Bool, opts:nvim.type.vim.api.keyset.Runtime):lua.Table<Int, String>;

	/**
		 WARNING: This feature is experimental/unstable.
		
		 Find files in runtime directories
		
		@*param* `pat` — pattern of files to search for
		
		@*param* `all` — whether to return all matches or only the first
		
		@*param* `opts` — is_lua: only search Lua subdirs
		
		@*return* — list of absolute paths to the found files
	**/
	inline static function nvim__get_runtime(pat:Array<String>, all:Bool, opts:nvim.type.vim.api.keyset.Runtime):lua.Table<Int, String> {
		final pat:nvim.helper.Native.LuaArray<String> = pat;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.Runtime> = opts;
		return __nvim__get_runtime(pat, all, opts);
	}

	/**
		 WARNING: This feature is experimental/unstable.
		
		 Returns object given as argument.
		
		 This API function is used for testing. One should not rely on its presence
		 in plugins.
		
		@*param* `obj` — Object to return.
		
		@*return* — its argument.
	**/
	static function nvim__id(obj:Any):Any;

	@:native("nvim__id_array")
	private static function __nvim__id_array(arr:lua.Table<Int, Any>):lua.Table<Int, Any>;

	/**
		 WARNING: This feature is experimental/unstable.
		
		 Returns array given as argument.
		
		 This API function is used for testing. One should not rely on its presence
		 in plugins.
		
		@*param* `arr` — Array to return.
		
		@*return* — its argument.
	**/
	inline static function nvim__id_array(arr:Array<Any>):lua.Table<Int, Any> {
		final arr:nvim.helper.Native.LuaArray<Any> = arr;
		return __nvim__id_array(arr);
	}

	@:native("nvim__id_dict")
	private static function __nvim__id_dict(dct:lua.Table.AnyTable):lua.Table.AnyTable;

	/**
		 WARNING: This feature is experimental/unstable.
		
		 Returns dict given as argument.
		
		 This API function is used for testing. One should not rely on its presence
		 in plugins.
		
		@*param* `dct` — Dict to return.
		
		@*return* — its argument.
	**/
	inline static function nvim__id_dict(dct:lua.Table.AnyTable):lua.Table.AnyTable {
		final dct:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = dct;
		return __nvim__id_dict(dct);
	}

	/**
		 WARNING: This feature is experimental/unstable.
		
		 Returns floating-point value given as argument.
		
		 This API function is used for testing. One should not rely on its presence
		 in plugins.
		
		@*param* `flt` — Value to return.
		
		@*return* — its argument.
	**/
	static function nvim__id_float(flt:Float):Float;

	/**
		 WARNING: This feature is experimental/unstable.
		
		 NB: if your UI doesn't use hlstate, this will not return hlstate first time.
	**/
	static function nvim__inspect_cell(grid:Int, row:Int, col:Int):lua.Table<Int, Any>;

	/**
		 WARNING: This feature is experimental/unstable.
		
		 For testing. The condition in schar_cache_clear_if_full is hard to
		 reach, so this function can be used to force a cache clear in a test.
	**/
	static function nvim__invalidate_glyph_cache():Dynamic;

	/**
		 WARNING: This feature is experimental/unstable.
		
		 Get the properties for namespace
		
		@*param* `ns_id` — Namespace
		
		@*return* — Map defining the namespace properties, see |nvim__ns_set()|
	**/
	static function nvim__ns_get(ns_id:Int):nvim.type.vim.api.keyset.NsOpts;

	@:native("nvim__ns_set")
	private static function __nvim__ns_set(ns_id:Int, opts:nvim.type.vim.api.keyset.NsOpts):Dynamic;

	/**
		 WARNING: This feature is experimental/unstable.
		
		 Set some properties for namespace
		
		@*param* `ns_id` — Namespace
		
		@*param* `opts` — Optional parameters to set:
		
		 - wins: a list of windows to be scoped in
	**/
	inline static function nvim__ns_set(ns_id:Int, opts:nvim.type.vim.api.keyset.NsOpts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.NsOpts> = opts;
		return __nvim__ns_set(ns_id, opts);
	}

	@:native("nvim__redraw")
	private static function __nvim__redraw(opts:nvim.type.vim.api.keyset.Redraw):Dynamic;

	/**
		 WARNING: This feature is experimental/unstable.
		
		 Instruct Nvim to redraw various components.
		
		
		 @see `:help :redraw`
		
		@*param* `opts` — Optional parameters.
		
		 - buf: Target a specific buffer number as described below.
		 - cursor: Immediately update cursor position on the screen in
		   `win` or the current window.
		 - flush: Update the screen with pending updates.
		 - range: Redraw a range in `buf`, the buffer in `win` or the
		   current buffer (useful for decoration providers). Expects a
		   tuple `[first, last]` with the first and last line number
		   of the range, 0-based end-exclusive `api-indexing`.
		 - statuscolumn: Redraw the 'statuscolumn' in `buf`, `win` or
		   all windows.
		 - statusline: Redraw the 'statusline' in `buf`, `win` or all
		   windows.
		 - tabline: Redraw the 'tabline'.
		 - valid: When present mark `win`, `buf`, or all windows for
		   redraw. When `true`, only redraw changed lines (useful for
		   decoration providers). When `false`, forcefully redraw.
		 - win: Target a specific `window-ID` as described below.
		 - winbar: Redraw the 'winbar' in `buf`, `win` or all windows.
	**/
	inline static function nvim__redraw(opts:nvim.type.vim.api.keyset.Redraw):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.Redraw> = opts;
		return __nvim__redraw(opts);
	}

	/**
		 WARNING: This feature is experimental/unstable.
	**/
	static function nvim__runtime_inspect():lua.Table<Int, Any>;

	/**
		 WARNING: This feature is experimental/unstable.
	**/
	static function nvim__screenshot(path:String):Dynamic;

	/**
		 WARNING: This feature is experimental/unstable.
		
		 Gets internal stats.
		
		@*return* — Map of various internal stats.
	**/
	static function nvim__stats():lua.Table.AnyTable;

	/**
		 WARNING: This feature is experimental/unstable.
	**/
	static function nvim__unpack(str:String):Any;

	@:deprecated
	static function nvim_buf_add_highlight(buffer:Int, ns_id:Int, hl_group:String, line:Int, col_start:Int, col_end:Int):Int;

	@:native("nvim_buf_attach")
	private static function __nvim_buf_attach(buf:Int, send_buffer:Bool, opts:nvim.type.vim.api.keyset.BufAttach):Bool;

	/**
		 Activates `api-buffer-updates` events on a channel, or as Lua callbacks.
		
		 Example (Lua): capture buffer updates in a global `events` variable
		 (use "vim.print(events)" to see its contents):
		
		 ```lua
		 events = {}
		 vim.api.nvim_buf_attach(0, false, {
		   on_lines = function(...)
		     table.insert(events, {...})
		   end,
		 })
		 ```
		
		
		 @see `:help api-buffer-updates-lua`
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*param* `send_buffer` — True if the initial notification should contain the
		
		 whole buffer: first notification will be `nvim_buf_lines_event`.
		 Else the first notification will be `nvim_buf_changedtick_event`.
		 Not for Lua callbacks.
		
		@*param* `opts` — Optional parameters.
		
		 - on_bytes: Called on granular changes (compared to on_lines). Not called on buffer
		   reload (`:checktime`, `:edit`, …), see `on_reload:`. Return a [lua-truthy] value
		   to detach. Args:
		   - the string "bytes"
		   - buffer id
		   - b:changedtick
		   - start row of the changed text (zero-indexed)
		   - start column of the changed text
		   - byte offset of the changed text (from the start of
		       the buffer)
		   - old end row of the changed text (offset from start row)
		   - old end column of the changed text
		     (if old end row = 0, offset from start column)
		   - old end byte length of the changed text
		   - new end row of the changed text (offset from start row)
		   - new end column of the changed text
		     (if new end row = 0, offset from start column)
		   - new end byte length of the changed text
		 - on_changedtick: Called on [changetick] increment without text change. Args:
		   - the string "changedtick"
		   - buffer id
		   - b:changedtick
		 - on_detach: Called on detach. Args:
		   - the string "detach"
		   - buffer id
		 - on_lines: Called on linewise changes. Not called on buffer reload (`:checktime`,
		   `:edit`, …), see `on_reload:`. Return a [lua-truthy] value to detach. Args:
		   - the string "lines"
		   - buffer id
		   - b:changedtick
		   - first line that changed (zero-indexed)
		   - last line that was changed
		   - last line in the updated range
		   - byte count of previous contents
		   - deleted_codepoints (if `utf_sizes` is true)
		   - deleted_codeunits (if `utf_sizes` is true)
		 - on_reload: Called on whole-buffer load (`:checktime`, `:edit`, …). Clients should
		   typically re-fetch the entire buffer contents. Args:
		   - the string "reload"
		   - buffer id
		 - preview: also attach to command preview (i.e. 'inccommand')
		   events.
		 - utf_sizes: include UTF-32 and UTF-16 size of the replaced
		   region, as args to `on_lines`.
		
		@*return* — False if attach failed (invalid parameter, or buffer isn't loaded);
		
		 otherwise True.
		See: ~vim.api.nvim_buf_detach~
	**/
	inline static function nvim_buf_attach(buf:Int, send_buffer:Bool, opts:nvim.type.vim.api.keyset.BufAttach):Bool {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.BufAttach> = opts;
		return __nvim_buf_attach(buf, send_buffer, opts);
	}

	/**
		 Call a function with buffer as temporary current buffer.
		
		 This temporarily switches current buffer to `buf`.
		 If the current window already shows `buf`, the window is not switched.
		 If a window inside the current tabpage (including a float) already shows the
		 buffer, then one of those windows will be set as current window temporarily.
		 Otherwise a temporary scratch window (called the "autocmd window" for
		 historical reasons) will be used.
		
		 This is useful e.g. to call Vimscript functions that only work with the
		 current buffer/window currently, like `jobstart(…, {'term': v:true})`.
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*param* `fun` — Function to call inside the buffer (currently Lua callable
		
		 only)
		
		@*return* — Return value of function.
	**/
	static function nvim_buf_call(buf:Int, fun:haxe.Constraints.Function):Any;

	@:deprecated
	static function nvim_buf_clear_highlight(buffer:Int, ns_id:Int, line_start:Int, line_end:Int):Dynamic;

	/**
		 Clears `namespace`d objects (highlights, `extmarks`, virtual text) from
		 a region.
		
		 Lines are 0-indexed. `api-indexing`  To clear the namespace in the entire
		 buffer, specify line_start=0 and line_end=-1.
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*param* `ns_id` — Namespace to clear, or -1 to clear all namespaces.
		
		@*param* `line_start` — Start of range of lines to clear
		
		@*param* `line_end` — End of range of lines to clear (exclusive) or -1 to clear
		
		 to end of buffer.
	**/
	static function nvim_buf_clear_namespace(buf:Int, ns_id:Int, line_start:Int, line_end:Int):Dynamic;

	@:native("nvim_buf_create_user_command")
	private static function __nvim_buf_create_user_command(buf:Int, name:String, cmd:Any, opts:nvim.type.vim.api.keyset.UserCommand):Dynamic;

	/**
		 Creates a buffer-local command `user-commands`.
		
		@*param* `buf` — Buffer id, or 0 for current buffer.
		
		See: [vim.api.nvim_create_user_command](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#1060#9)
	**/
	inline static function nvim_buf_create_user_command(buf:Int, name:String, cmd:Any, opts:nvim.type.vim.api.keyset.UserCommand):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.UserCommand> = opts;
		return __nvim_buf_create_user_command(buf, name, cmd, opts);
	}

	/**
		 Removes an `extmark`.
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*param* `ns_id` — Namespace id from `nvim_create_namespace()`
		
		@*param* `id` — Extmark id
		
		@*return* — true if the extmark was found, else false
	**/
	static function nvim_buf_del_extmark(buf:Int, ns_id:Int, id:Int):Bool;

	/**
		 Unmaps a buffer-local `mapping` for the given mode.
		
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		See: [vim.api.nvim_del_keymap](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#1097#9)
	**/
	static function nvim_buf_del_keymap(buf:Int, mode:String, lhs:String):Dynamic;

	/**
		 Deletes a named mark in the buffer. See `mark-motions`.
		
		 Note:
		 only deletes marks set in the buffer, if the mark is not set
		 in the buffer it will return false.
		
		@*param* `buf` — Buffer to set the mark on
		
		@*param* `name` — Mark name
		
		@*return* — true if the mark was deleted, else false.
		
		See:
		  * [vim.api.nvim_buf_set_mark](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#774#9)
		  * [vim.api.nvim_del_mark](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#1108#9)
	**/
	static function nvim_buf_del_mark(buf:Int, name:String):Bool;

	/**
		 Delete a buffer-local user-defined command.
		
		 Only commands created with `:command-buffer` or
		 `nvim_buf_create_user_command()` can be deleted with this function.
		
		@*param* `buf` — Buffer id, or 0 for current buffer.
		
		@*param* `name` — Name of the command to delete.
	**/
	static function nvim_buf_del_user_command(buf:Int, name:String):Dynamic;

	/**
		 Removes a buffer-scoped (b:) variable
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*param* `name` — Variable name
	**/
	static function nvim_buf_del_var(buf:Int, name:String):Dynamic;

	@:native("nvim_buf_delete")
	private static function __nvim_buf_delete(buf:Int, opts:nvim.type.vim.api.keyset.BufDelete):Dynamic;

	/**
		 Deletes a buffer and its metadata (like `:bwipeout`).
		
		 To get `:bdelete` behavior, reset 'buflisted' and pass `unload=true`:
		 ```lua
		 vim.bo.buflisted = false
		 vim.api.nvim_buf_delete(0, { unload = true })
		 ```
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*param* `opts` — Optional parameters. Keys:
		
		 - force:  Force deletion, ignore unsaved changes.
		 - unload: Unloaded only (`:bunload`), do not delete.
	**/
	inline static function nvim_buf_delete(buf:Int, opts:nvim.type.vim.api.keyset.BufDelete):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.BufDelete> = opts;
		return __nvim_buf_delete(buf, opts);
	}

	/**
		 Gets a changed tick of a buffer
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*return* — `b:changedtick` value.
	**/
	static function nvim_buf_get_changedtick(buf:Int):Int;

	@:native("nvim_buf_get_commands")
	private static function __nvim_buf_get_commands(buf:Int, opts:nvim.type.vim.api.keyset.GetCommands):nvim.type.vim.api.keyset.CommandInfo;

	/**
		 Gets a map of buffer-local `user-commands`.
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*param* `opts` — Optional parameters. Currently not used.
		
		@*return* — Map of maps describing commands.
	**/
	inline static function nvim_buf_get_commands(buf:Int, opts:nvim.type.vim.api.keyset.GetCommands):nvim.type.vim.api.keyset.CommandInfo {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.GetCommands> = opts;
		return __nvim_buf_get_commands(buf, opts);
	}

	@:native("nvim_buf_get_extmark_by_id")
	private static function __nvim_buf_get_extmark_by_id(buf:Int, ns_id:Int, id:Int, opts:nvim.type.vim.api.keyset.GetExtmark):{ var 1 : Int; var 2 : Int; @:optional
	var 3 : Null<nvim.type.vim.api.keyset.ExtmarkDetails>; };

	/**
		 Gets the position (0-indexed) of an `extmark`.
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*param* `ns_id` — Namespace id from `nvim_create_namespace()`
		
		@*param* `id` — Extmark id
		
		@*param* `opts` — Optional parameters. Keys:
		
		 - details: Whether to include the details dict
		 - hl_name: Whether to include highlight group name instead of id, true if omitted
		
		@*return* — 0-indexed (row, col, details?) tuple or empty list () if extmark id was absent.  The
		
		 optional `details` dictionary contains the same keys as `opts` in |nvim_buf_set_extmark()|,
		 except for `id`, `conceal_lines` and `ephemeral`. It also contains the following keys:
		
		 - ns_id: |namespace| id
		 - invalid: boolean that indicates whether the mark is hidden because the entirety of
		 text span range is deleted. See also the key `invalidate` in |nvim_buf_set_extmark()|.
	**/
	inline static function nvim_buf_get_extmark_by_id(buf:Int, ns_id:Int, id:Int, opts:nvim.type.vim.api.keyset.GetExtmark):{ var 1 : Int; var 2 : Int; @:optional
	var 3 : Null<nvim.type.vim.api.keyset.ExtmarkDetails>; } {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.GetExtmark> = opts;
		return __nvim_buf_get_extmark_by_id(buf, ns_id, id, opts);
	}

	@:native("nvim_buf_get_extmarks")
	private static function __nvim_buf_get_extmarks(buf:Int, ns_id:Int, start:Any, end_:Any, opts:nvim.type.vim.api.keyset.GetExtmarks):lua.Table<Int, nvim.type.vim.api.keyset.GetExtmarkItem>;

	/**
		 Gets `extmarks` in "traversal order" from a `charwise` region defined by
		 buffer positions (inclusive, 0-indexed `api-indexing`).
		
		 Region can be given as (row,col) tuples, or valid extmark ids (whose
		 positions define the bounds). 0 and -1 are understood as (0,0) and (-1,-1)
		 respectively, thus the following are equivalent:
		
		 ```lua
		 vim.api.nvim_buf_get_extmarks(0, my_ns, 0, -1, {})
		 vim.api.nvim_buf_get_extmarks(0, my_ns, {0,0}, {-1,-1}, {})
		 ```
		
		 If `end` is less than `start`, marks are returned in reverse order.
		 (Useful with `limit`, to get the first marks prior to a given position.)
		
		 Note: For a reverse range, `limit` does not actually affect the traversed
		 range, just how many marks are returned
		
		 Note: when using extmark ranges (marks with a end_row/end_col position)
		 the `overlap` option might be useful. Otherwise only the start position
		 of an extmark will be considered.
		
		 Note: legacy signs placed through the `:sign` commands are implemented
		 as extmarks and will show up here. Their details array will contain a
		 `sign_name` field.
		
		 Example:
		
		 ```lua
		 local api = vim.api
		 local pos = api.nvim_win_get_cursor(0)
		 local ns  = api.nvim_create_namespace('my-plugin')
		 -- Create new extmark at line 1, column 1.
		 local m1  = api.nvim_buf_set_extmark(0, ns, 0, 0, {})
		 -- Create new extmark at line 3, column 1.
		 local m2  = api.nvim_buf_set_extmark(0, ns, 2, 0, {})
		 -- Get extmarks only from line 3.
		 local ms  = api.nvim_buf_get_extmarks(0, ns, {2,0}, {2,0}, {})
		 -- Get all marks in this buffer + namespace.
		 local all = api.nvim_buf_get_extmarks(0, ns, 0, -1, {})
		 vim.print(ms)
		 ```
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*param* `ns_id` — Namespace id from `nvim_create_namespace()` or -1 for all namespaces
		
		@*param* `start` — Start of range: a 0-indexed (row, col) or valid extmark id
		
		 (whose position defines the bound). `api-indexing`
		
		@*param* `end_` — End of range (inclusive): a 0-indexed (row, col) or valid
		
		 extmark id (whose position defines the bound). `api-indexing`
		
		@*param* `opts` — Optional parameters. Keys:
		
		 - details: Whether to include the details dict
		 - hl_name: Whether to include highlight group name instead of id, true if omitted
		 - limit:  Maximum number of marks to return
		 - overlap: Also include marks which overlap the range, even if
		            their start position is less than `start`
		 - type: Filter marks by type: "highlight", "sign", "virt_text" and "virt_lines"
		
		@*return* — List of `[extmark_id, row, col, details?]` tuples in "traversal order". For the
		
		 `details` dictionary, see |nvim_buf_get_extmark_by_id()|.
	**/
	inline static function nvim_buf_get_extmarks(buf:Int, ns_id:Int, start:Any, end_:Any, opts:nvim.type.vim.api.keyset.GetExtmarks):lua.Table<Int, nvim.type.vim.api.keyset.GetExtmarkItem> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.GetExtmarks> = opts;
		return __nvim_buf_get_extmarks(buf, ns_id, start, end_, opts);
	}

	/**
		 Gets a list of buffer-local `mapping` definitions.
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*param* `mode` — Mode short-name ("n", "i", "v", ...)
		
		@*return* — Array of |maparg()|-like dictionaries describing mappings.
		
		 The "buf" key holds the associated buffer id.
	**/
	static function nvim_buf_get_keymap(buf:Int, mode:String):lua.Table<Int, nvim.type.vim.api.keyset.GetKeymap>;

	/**
		 Gets a line-range from the buffer.
		
		 Indexing is zero-based, end-exclusive. Negative indices are interpreted
		 as length+1+index: -1 refers to the index past the end. So to get the
		 last element use start=-2 and end=-1.
		
		 Out-of-bounds indices are clamped to the nearest valid value, unless
		 `strict_indexing` is set.
		
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*param* `start` — First line index
		
		@*param* `end_` — Last line index, exclusive
		
		@*param* `strict_indexing` — Whether out-of-bounds should be an error.
		
		@*return* — Array of lines, or empty array for unloaded buffer.
		
		See: [vim.api.nvim_buf_get_text](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#544#9)
	**/
	static function nvim_buf_get_lines(buf:Int, start:Int, end_:Int, strict_indexing:Bool):lua.Table<Int, String>;

	/**
		 Returns a `(row,col)` tuple representing the position of the named mark.
		 "End of line" column position is returned as `v:maxcol` (big number).
		 See `mark-motions`.
		
		 Marks are (1,0)-indexed. `api-indexing`
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*param* `name` — Mark name
		
		@*return* — (row, col) tuple, (0, 0) if the mark is not set, or is an
		
		 uppercase/file mark set in another buffer.
		See:
		  * [vim.api.nvim_buf_set_mark](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#774#9)
		  * [vim.api.nvim_buf_del_mark](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#337#9)
	**/
	static function nvim_buf_get_mark(buf:Int, name:String):{ var 1 : Int; var 2 : Int; };

	/**
		 Gets the full file name for the buffer
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*return* — Buffer name
	**/
	static function nvim_buf_get_name(buf:Int):String;

	@:deprecated
	static function nvim_buf_get_number(buffer:Int):Int;

	/**
		 Returns the byte offset of a line (0-indexed). `api-indexing`
		
		 Line 1 (index=0) has offset 0. UTF-8 bytes are counted. EOL is one byte.
		 'fileformat' and 'fileencoding' are ignored. The line index just after the
		 last line gives the total byte-count of the buffer. A final EOL byte is
		 counted if it would be written, see 'eol'.
		
		 Unlike `line2byte()`, throws error for out-of-bounds indexing.
		 Returns -1 for unloaded buffer.
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*param* `index` — Line index
		
		@*return* — Integer byte offset, or -1 for unloaded buffer.
	**/
	static function nvim_buf_get_offset(buf:Int, index:Int):Int;

	@:deprecated
	static function nvim_buf_get_option(buffer:Int, name:String):Any;

	@:native("nvim_buf_get_text")
	private static function __nvim_buf_get_text(buf:Int, start_row:Int, start_col:Int, end_row:Int, end_col:Int, opts:nvim.type.vim.api.keyset.Empty):lua.Table<Int, String>;

	/**
		 Gets a range from the buffer (may be partial lines, unlike `nvim_buf_get_lines()`).
		
		 Indexing is zero-based. Row indices are end-inclusive, and column indices
		 are end-exclusive.
		
		 Prefer `nvim_buf_get_lines()` when retrieving entire lines.
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*param* `start_row` — First line index
		
		@*param* `start_col` — Starting column (byte offset) on first line
		
		@*param* `end_row` — Last line index, inclusive
		
		@*param* `end_col` — Ending column (byte offset) on last line, exclusive
		
		@*param* `opts` — Optional parameters. Currently unused.
		
		@*return* — Array of lines, or empty array for unloaded buffer.
	**/
	inline static function nvim_buf_get_text(buf:Int, start_row:Int, start_col:Int, end_row:Int, end_col:Int, opts:nvim.type.vim.api.keyset.Empty):lua.Table<Int, String> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.Empty> = opts;
		return __nvim_buf_get_text(buf, start_row, start_col, end_row, end_col, opts);
	}

	/**
		 Gets a buffer-scoped (b:) variable.
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*param* `name` — Variable name
		
		@*return* — Variable value
	**/
	static function nvim_buf_get_var(buf:Int, name:String):Any;

	/**
		 Checks if a buffer is valid and loaded. See `api-buffer` for more info
		 about unloaded buffers.
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*return* — true if the buffer is valid and loaded, false otherwise.
	**/
	static function nvim_buf_is_loaded(buf:Int):Bool;

	/**
		 Checks if a buffer is valid.
		
		 Note:
		 Even if a buffer is valid it may have been unloaded. See |api-buffer|
		 for more info about unloaded buffers.
		
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*return* — true if the buffer is valid, false otherwise.
	**/
	static function nvim_buf_is_valid(buf:Int):Bool;

	/**
		 Returns the number of lines in the given buffer.
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*return* — Line count, or 0 for unloaded buffer. |api-buffer|
	**/
	static function nvim_buf_line_count(buf:Int):Int;

	@:native("nvim_buf_set_extmark")
	private static function __nvim_buf_set_extmark(buf:Int, ns_id:Int, line:Int, col:Int, opts:nvim.type.vim.api.keyset.SetExtmark):Int;

	/**
		 Creates or updates an `extmark`.
		
		 By default a new extmark is created when no id is passed in, but it is also
		 possible to create a new mark by passing in a previously unused id or move
		 an existing mark by passing in its id. The caller must then keep track of
		 existing and unused ids itself. (Useful over RPC, to avoid waiting for the
		 return value.)
		
		 Using the optional arguments, it is possible to use this to highlight
		 a range of text, and also to associate virtual text to the mark.
		
		 If present, the position defined by `end_col` and `end_row` should be after
		 the start position in order for the extmark to cover a range.
		 An earlier end position is not an error, but then it behaves like an empty
		 range (no highlighting).
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*param* `ns_id` — Namespace id from `nvim_create_namespace()`
		
		@*param* `line` — Line where to place the mark, 0-based. `api-indexing`
		
		@*param* `col` — Column where to place the mark, 0-based. `api-indexing`
		
		@*param* `opts` — Optional parameters.
		
		 - conceal: string which should be either empty or a single
		     character. Enable concealing similar to `:syn-conceal`.
		     When a character is supplied it is used as `:syn-cchar`.
		     "hl_group" is used as highlight for the cchar if provided,
		     otherwise it defaults to `hl-Conceal`.
		 - conceal_lines: string which should be empty. When
		     provided, lines in the range are not drawn at all
		     (according to 'conceallevel'); the next unconcealed line
		     is drawn instead.
		 - cursorline_hl_group: highlight group used for the sign
		     column text when the cursor is on the same line as the
		     mark and 'cursorline' is enabled.
		 - end_col : ending col of the mark, 0-based exclusive, or -1 to extend the range to end of line (if strict=false).
		 - end_right_gravity : boolean that indicates the direction
		     the extmark end position (if it exists) will be shifted
		     in when new text is inserted (true for right, false
		     for left). Defaults to false.
		 - end_row : ending line of the mark, 0-based inclusive.
		 - ephemeral : for use with `nvim_set_decoration_provider()`
		     callbacks. The mark will only be used for the current
		     redraw cycle, and not be permanently stored in the buffer.
		 - hl_eol : when true, for a multiline highlight covering the
		            EOL of a line, continue the highlight for the rest
		            of the screen line (just like for diff and
		            cursorline highlight).
		 - hl_group : highlight group used for the text range. This and below
		     highlight groups can be supplied either as a string or as an integer,
		     the latter of which can be obtained using `nvim_get_hl_id_by_name()`.
		
		     Multiple highlight groups can be stacked by passing an array (highest
		     priority last).
		 - hl_mode : control how highlights are combined with the
		             highlights of the text. Currently only affects
		             virt_text highlights, but might affect `hl_group`
		             in later versions.
		   - "replace": only show the virt_text color. This is the default.
		   - "combine": combine with background text color.
		   - "blend": blend with background text color.
		              Not supported for "inline" virt_text.
		
		 - id : id of the extmark to edit.
		 - invalidate : boolean that indicates whether to hide the
		     extmark if the entirety of its range is deleted. For
		     hidden marks, an "invalid" key is added to the "details"
		     array of `nvim_buf_get_extmarks()` and family. If
		     "undo_restore" is false, the extmark is deleted instead.
		 - line_hl_group: highlight group used for the whole line.
		 - number_hl_group: highlight group used for the number column.
		 - priority: a priority value for the highlight group, sign
		     attribute or virtual text. For virtual text, item with
		     highest priority is drawn last. For example treesitter
		     highlighting uses a value of 100.
		 - right_gravity : boolean that indicates the direction
		     the extmark will be shifted in when new text is inserted
		     (true for right, false for left). Defaults to true.
		 - sign_hl_group: highlight group used for the sign column text.
		 - sign_text: string of length 1-2 used to display in the
		     sign column.
		 - spell: boolean indicating that spell checking should be
		     performed within this extmark
		 - strict: boolean that indicates extmark should not be placed
		     if the line or column value is past the end of the
		     buffer or end of the line respectively. Defaults to true.
		 - ui_watched: boolean that indicates the mark should be drawn
		     by a UI. When set, the UI will receive win_extmark events.
		     Note: the mark is positioned by virt_text attributes. Can be
		     used together with virt_text.
		 - undo_restore : Restore the exact position of the mark
		     if text around the mark was deleted and then restored by undo.
		     Defaults to true.
		 - url: A URL to associate with this extmark. In the TUI, the OSC 8 control
		     sequence is used to generate a clickable hyperlink to this URL.
		 - virt_lines : virtual lines to add next to this mark
		     This should be an array over lines, where each line in
		     turn is an array over `[text, highlight]` tuples. In
		     general, buffer and window options do not affect the
		     display of the text. In particular 'wrap'
		     and 'linebreak' options do not take effect, so
		     the number of extra screen lines will always match
		     the size of the array. However the 'tabstop' buffer
		     option is still used for hard tabs. By default lines are
		     placed below the buffer line containing the mark.
		
		 - virt_lines_above: place virtual lines above instead.
		 - virt_lines_leftcol: Place virtual lines in the leftmost
		                       column of the window, bypassing
		                       sign and number columns.
		 - virt_lines_overflow: controls how to handle virtual lines wider
		     than the window. Currently takes the one of the following values:
		   - "trunc": truncate virtual lines on the right (default).
		   - "scroll": virtual lines can scroll horizontally with 'nowrap',
		      otherwise the same as "trunc".
		 - virt_text : [](file:///usr/local/share/nvim/runtime/lua/vim/_meta/virtual-text) to link to this mark.
		     A list of `[text, highlight]` tuples, each representing a
		     text chunk with specified highlight. `highlight` element
		     can either be a single highlight group, or an array of
		     multiple highlight groups that will be stacked
		     (highest priority last).
		 - virt_text_hide : hide the virtual text when the background
		                    text is selected or hidden because of
		                    scrolling with 'nowrap' or 'smoothscroll'.
		                    Currently only affects "overlay" virt_text.
		 - virt_text_pos : position of virtual text. Possible values:
		   - "eol": right after eol character (default).
		   - "eol_right_align": display right aligned in the window
		                        unless the virtual text is longer than
		                        the space available. If the virtual
		                        text is too long, it is truncated to
		                        fit in the window after the EOL
		                        character. If the line is wrapped, the
		                        virtual text is shown after the end of
		                        the line rather than the previous
		                        screen line.
		   - "overlay": display over the specified column, without
		                shifting the underlying text.
		   - "right_align": display right aligned in the window.
		   - "inline": display at the specified column, and
		               shift the buffer text to the right as needed.
		 - virt_text_repeat_linebreak : repeat the virtual text on
		                                wrapped lines.
		 - virt_text_win_col : position the virtual text at a fixed
		                       window column (starting from the first
		                       text column of the screen line) instead
		                       of "virt_text_pos".
		
		@*return* — Id of the created/updated extmark
	**/
	inline static function nvim_buf_set_extmark(buf:Int, ns_id:Int, line:Int, col:Int, opts:nvim.type.vim.api.keyset.SetExtmark):Int {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.SetExtmark> = opts;
		return __nvim_buf_set_extmark(buf, ns_id, line, col, opts);
	}

	@:native("nvim_buf_set_keymap")
	private static function __nvim_buf_set_keymap(buf:Int, mode:String, lhs:String, rhs:String, opts:nvim.type.vim.api.keyset.Keymap):Dynamic;

	/**
		 Sets a buffer-local `mapping` for the given mode.
		
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		See: [vim.api.nvim_set_keymap](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#2309#9)
	**/
	inline static function nvim_buf_set_keymap(buf:Int, mode:String, lhs:String, rhs:String, opts:nvim.type.vim.api.keyset.Keymap):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.Keymap> = opts;
		return __nvim_buf_set_keymap(buf, mode, lhs, rhs, opts);
	}

	@:native("nvim_buf_set_lines")
	private static function __nvim_buf_set_lines(buf:Int, start:Int, end_:Int, strict_indexing:Bool, replacement:lua.Table<Int, String>):Dynamic;

	/**
		 Sets (replaces) a line-range in the buffer.
		
		 Indexing is zero-based, end-exclusive. Negative indices are interpreted
		 as length+1+index: -1 refers to the index past the end. So to change
		 or delete the last line use start=-2 and end=-1.
		
		 To insert lines at a given index, set `start` and `end` to the same index.
		 To delete a range of lines, set `replacement` to an empty array.
		
		 Out-of-bounds indices are clamped to the nearest valid value, unless
		 `strict_indexing` is set.
		
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*param* `start` — First line index
		
		@*param* `end_` — Last line index, exclusive
		
		@*param* `strict_indexing` — Whether out-of-bounds should be an error.
		
		@*param* `replacement` — Array of lines to use as replacement
		
		See: [vim.api.nvim_buf_set_text](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#812#9)
	**/
	inline static function nvim_buf_set_lines(buf:Int, start:Int, end_:Int, strict_indexing:Bool, replacement:Array<String>):Dynamic {
		final replacement:nvim.helper.Native.LuaArray<String> = replacement;
		return __nvim_buf_set_lines(buf, start, end_, strict_indexing, replacement);
	}

	@:native("nvim_buf_set_mark")
	private static function __nvim_buf_set_mark(buf:Int, name:String, line:Int, col:Int, opts:nvim.type.vim.api.keyset.Empty):Bool;

	/**
		 Sets a named mark in the given buffer, all marks are allowed
		 file/uppercase, visual, last change, etc. See `mark-motions`.
		
		 Marks are (1,0)-indexed. `api-indexing`
		
		 Note:
		 Passing 0 as line deletes the mark
		
		
		@*param* `buf` — Buffer to set the mark on
		
		@*param* `name` — Mark name
		
		@*param* `line` — Line number
		
		@*param* `col` — Column/row number
		
		@*param* `opts` — Optional parameters. Reserved for future use.
		
		@*return* — true if the mark was set, else false.
		
		See:
		  * [vim.api.nvim_buf_del_mark](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#337#9)
		  * [vim.api.nvim_buf_get_mark](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#496#9)
	**/
	inline static function nvim_buf_set_mark(buf:Int, name:String, line:Int, col:Int, opts:nvim.type.vim.api.keyset.Empty):Bool {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.Empty> = opts;
		return __nvim_buf_set_mark(buf, name, line, col, opts);
	}

	/**
		 Sets the full file name for a buffer, like `:file_f`
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*param* `name` — Buffer name
	**/
	static function nvim_buf_set_name(buf:Int, name:String):Dynamic;

	@:deprecated
	static function nvim_buf_set_option(buffer:Int, name:String, value:Any):Dynamic;

	@:native("nvim_buf_set_text")
	private static function __nvim_buf_set_text(buf:Int, start_row:Int, start_col:Int, end_row:Int, end_col:Int, replacement:lua.Table<Int, String>):Dynamic;

	/**
		 Sets (replaces) a range in the buffer
		
		 This is recommended over `nvim_buf_set_lines()` when only modifying parts of
		 a line, as extmarks will be preserved on non-modified parts of the touched
		 lines.
		
		 Indexing is zero-based. Row indices are end-inclusive, and column indices
		 are end-exclusive.
		
		 To insert text at a given `(row, column)` location, use `start_row = end_row
		 = row` and `start_col = end_col = col`. To delete the text in a range, use
		 `replacement = {}`.
		
		 Note:
		 Prefer |nvim_buf_set_lines()| (for performance) to add or delete entire lines.
		 Prefer |nvim_paste()| or |nvim_put()| to insert (instead of replace) text at cursor.
		
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*param* `start_row` — First line index
		
		@*param* `start_col` — Starting column (byte offset) on first line
		
		@*param* `end_row` — Last line index, inclusive
		
		@*param* `end_col` — Ending column (byte offset) on last line, exclusive
		
		@*param* `replacement` — Array of lines to use as replacement
	**/
	inline static function nvim_buf_set_text(buf:Int, start_row:Int, start_col:Int, end_row:Int, end_col:Int, replacement:Array<String>):Dynamic {
		final replacement:nvim.helper.Native.LuaArray<String> = replacement;
		return __nvim_buf_set_text(buf, start_row, start_col, end_row, end_col, replacement);
	}

	/**
		 Sets a buffer-scoped (b:) variable
		
		@*param* `buf` — Buffer id, or 0 for current buffer
		
		@*param* `name` — Variable name
		
		@*param* `value` — Variable value
	**/
	static function nvim_buf_set_var(buf:Int, name:String, value:Any):Dynamic;

	@:native("nvim_buf_set_virtual_text")
	private static function __nvim_buf_set_virtual_text(buffer:Int, src_id:Int, line:Int, chunks:lua.Table<Int, Any>, opts:nvim.type.vim.api.keyset.Empty):Int;

	@:deprecated
	inline static function nvim_buf_set_virtual_text(buffer:Int, src_id:Int, line:Int, chunks:Array<Any>, opts:nvim.type.vim.api.keyset.Empty):Int {
		final chunks:nvim.helper.Native.LuaArray<Any> = chunks;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.Empty> = opts;
		return __nvim_buf_set_virtual_text(buffer, src_id, line, chunks, opts);
	}

	@:native("nvim_call_dict_function")
	private static function __nvim_call_dict_function(dict:Any, fn:String, args:lua.Table<Int, Any>):Any;

	/**
		 Calls a Vimscript `Dictionary-function` with the given arguments.
		
		 On execution error: fails with Vimscript error, updates v:errmsg.
		
		@*param* `dict` — Dict, or String evaluating to a Vimscript `self` dict
		
		@*param* `fn` — Name of the function defined on the Vimscript dict
		
		@*param* `args` — Function arguments packed in an Array
		
		@*return* — Result of the function call
	**/
	inline static function nvim_call_dict_function(dict:Any, fn:String, args:Array<Any>):Any {
		final args:nvim.helper.Native.LuaArray<Any> = args;
		return __nvim_call_dict_function(dict, fn, args);
	}

	@:native("nvim_call_function")
	private static function __nvim_call_function(fn:String, args:lua.Table<Int, Any>):Any;

	/**
		 Calls a Vimscript function with the given arguments.
		
		 On execution error: fails with Vimscript error, updates v:errmsg.
		
		@*param* `fn` — Function to call
		
		@*param* `args` — Function arguments packed in an Array
		
		@*return* — Result of the function call
	**/
	inline static function nvim_call_function(fn:String, args:Array<Any>):Any {
		final args:nvim.helper.Native.LuaArray<Any> = args;
		return __nvim_call_function(fn, args);
	}

	/**
		 Sends raw data to channel `chan`. `channel-bytes`
		 - For a job, it writes it to the stdin of the process.
		 - For the stdio channel `channel-stdio`, it writes to Nvim's stdout.
		 - For an internal terminal instance (`nvim_open_term()`) it writes directly to terminal output.
		
		 This function writes raw data, not RPC messages. Use `vim.rpcrequest()` and `vim.rpcnotify()` if
		 the channel expects RPC messages (i.e. it was created with `rpc=true`).
		
		 To write data to the `TUI` host terminal, see `nvim_ui_send()`.
		
		@*param* `chan` — Channel id
		
		@*param* `data` — Data to write. 8-bit clean: may contain NUL bytes.
	**/
	static function nvim_chan_send(chan:Int, data:String):Dynamic;

	@:native("nvim_clear_autocmds")
	private static function __nvim_clear_autocmds(opts:nvim.type.vim.api.keyset.ClearAutocmds):Dynamic;

	/**
		 Clears all autocommands matching the {opts} query. To delete autocmds see `nvim_del_autocmd()`.
		
		@*param* `opts` — Optional parameters:
		
		 - buf: (`integer?`) Select `autocmd-buflocal` autocommands. Not allowed with {pattern}.
		 - event: (`vim.api.keyset.events|vim.api.keyset.events[]?`)
		   Examples:
		   - event: "pat1"
		   - event: { "pat1" }
		   - event: { "pat1", "pat2", "pat3" }
		 - group: (`string|int?`) Group name or id.
		   - NOTE: If not given, matches autocmds *not* in any group.
		 - pattern: (`string|table?`) Filter by patterns (exact match). Not allowed with {buf}.
		   - Example: if you have `*.py` as that pattern for the autocmd, you must pass `*.py`
		     exactly to clear it. `test.py` will not match the pattern.
	**/
	inline static function nvim_clear_autocmds(opts:nvim.type.vim.api.keyset.ClearAutocmds):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.ClearAutocmds> = opts;
		return __nvim_clear_autocmds(opts);
	}

	@:native("nvim_cmd")
	private static function __nvim_cmd(cmd:nvim.type.vim.api.keyset.Cmd, opts:nvim.type.vim.api.keyset.CmdOpts):String;

	/**
		 Executes an Ex command `cmd`, specified as a Dict with the same structure as returned by
		 `nvim_parse_cmd()`.
		
		 Use `magic={…=false}` to disable special chars:
		 ```lua
		 vim.api.nvim_cmd({
		     cmd = 'edit',
		     args = { '%foo"|bar#baz"' },
		     magic = { file = false, bar = false }
		   },
		   {}
		 )
		 ```
		
		 - See `nvim_parse_cmd()` to parse a cmdline string (which can then be passed to `nvim_cmd`).
		 - See `nvim_command()` to execute a cmdline string.
		
		 On execution error: fails with Vimscript error, updates v:errmsg.
		
		
		@*param* `cmd` — Command to execute, a Dict with the same structure as the return value of
		
		 `nvim_parse_cmd()` (except "addr", "nargs" and "nextcmd" are ignored).
		 All keys except "cmd" are optional.
		
		@*param* `opts` — Optional parameters.
		
		 - output: (boolean, default false) Whether to return command output.
		
		@*return* — Command output (non-error, non-shell |:!|) if `output` is true, else empty string.
		
		See:
		  * [vim.api.nvim_command](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#918#9)
		  * [vim.api.nvim_exec2](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#1223#9)
		  * [vim.api.nvim_parse_cmd](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#1958#9)
	**/
	inline static function nvim_cmd(cmd:nvim.type.vim.api.keyset.Cmd, opts:nvim.type.vim.api.keyset.CmdOpts):String {
		final cmd:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.Cmd> = cmd;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.CmdOpts> = opts;
		return __nvim_cmd(cmd, opts);
	}

	/**
		 Executes an Ex command.
		
		 On execution error: fails with Vimscript error, updates v:errmsg.
		
		 Prefer `nvim_cmd()` or `nvim_exec2()` instead. To modify an Ex command in a structured way
		 before executing it, modify the result of `nvim_parse_cmd()` then pass it to `nvim_cmd()`.
		
		@*param* `cmd` — Ex command string
	**/
	static function nvim_command(cmd:String):Dynamic;

	/**
		See: [vim.api.nvim_exec2](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#1223#9)
	**/
	@:deprecated
	static function nvim_command_output(command:String):String;

	@:native("nvim_create_augroup")
	private static function __nvim_create_augroup(name:String, opts:nvim.type.vim.api.keyset.CreateAugroup):Int;

	/**
		 Create or get an autocommand group `autocmd-groups`.
		
		 To get an existing group id, do:
		
		 ```lua
		 local id = vim.api.nvim_create_augroup('my.lsp.config', {
		   clear = false
		 })
		 ```
		
		 @see `:help autocmd-groups`
		
		@*param* `name` — Group name
		
		@*param* `opts` — Optional parameters:
		
		 - clear (`boolean?`, default: true) Clear existing commands in the group `autocmd-groups`.
		
		@*return* — Group id.
	**/
	inline static function nvim_create_augroup(name:String, opts:nvim.type.vim.api.keyset.CreateAugroup):Int {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.CreateAugroup> = opts;
		return __nvim_create_augroup(name, opts);
	}

	@:native("nvim_create_autocmd")
	private static function __nvim_create_autocmd(event:haxe.extern.EitherType<nvim.type.vim.api.keyset.Events, lua.Table<Int, nvim.type.vim.api.keyset.Events>>, opts:nvim.type.vim.api.keyset.CreateAutocmd):Int;

	/**
		 Creates an `autocommand` event handler, defined by `callback` (Lua function or Vimscript
		 function _name_ string) or `command` (Ex command string).
		
		 Example using Lua callback:
		
		 ```lua
		 vim.api.nvim_create_autocmd({'BufEnter', 'BufWinEnter'}, {
		   pattern = {'*.c', '*.h'},
		   callback = function(ev)
		     print(string.format('event fired: %s', vim.inspect(ev)))
		   end
		 })
		 ```
		
		 Example using an Ex command as the handler:
		
		 ```lua
		 vim.api.nvim_create_autocmd({'BufEnter', 'BufWinEnter'}, {
		   pattern = {'*.c', '*.h'},
		   command = "echo 'Entering a C or C++ file'",
		 })
		 ```
		
		 Note: `pattern` is NOT automatically expanded (unlike with `:autocmd`), thus names like "$HOME"
		 and "~" must be expanded explicitly:
		
		 ```lua
		 pattern = vim.fn.expand('~') .. '/some/path/*.py'
		 ```
		
		 @see `:help autocommand`
		
		@*param* `event` — Event(s) that will trigger the handler (`callback` or `command`).
		
		@*param* `opts` — Options dict:
		
		 - buf (`integer?`) Buffer id for buffer-local autocommands `autocmd-buflocal`.
		   Not allowed with {pattern}.
		 - callback (`function|string?`) Lua function (or Vimscript function name, if string)
		   called when the event(s) is triggered. Lua callback can return `lua-truthy` to delete
		   the autocommand. Callback receives one argument, a table with keys: [event-args](file:///usr/local/share/nvim/runtime/lua/vim/_meta)
		     - buf: (`number`) [<abuf>]
		     - data: (`any`) Arbitrary data passed from [nvim_exec_autocmds()] [event-data](file:///usr/local/share/nvim/runtime/lua/vim/_meta)
		     - event: (`vim.api.keyset.events`) Name of the triggered event `autocmd-events`
		     - file: (`string`) [<afile>] (not expanded to a full path)
		     - group: (`number?`) Group id, if any
		     - id: (`number`) Autocommand id
		     - match: (`string`) [<amatch>] (expanded to a full path)
		 - command (string?) Vim command executed on event. Not allowed with {callback}.
		 - desc (`string?`) Description (for documentation and troubleshooting).
		 - group (`string|integer?`) Group name or id to match against.
		 - nested (`boolean?`, default: false) Run nested autocommands `autocmd-nested`.
		 - once (`boolean?`, default: false) Handle the event only once `autocmd-once`.
		 - pattern (`string|array?`) Pattern(s) to match literally `autocmd-pattern`.
		
		@*return* — Autocommand id (number)
		
		```lua
		event:
		    | 'BufAdd'
		    | 'BufCreate'
		    | 'BufDelete'
		    | 'BufEnter'
		    | 'BufFilePost'
		    | 'BufFilePre'
		    | 'BufHidden'
		    | 'BufLeave'
		    | 'BufModifiedSet'
		    | 'BufNew'
		    | 'BufNewFile'
		    | 'BufRead'
		    | 'BufReadCmd'
		    | 'BufReadPost'
		    | 'BufReadPre'
		    | 'BufUnload'
		    | 'BufWinEnter'
		    | 'BufWinLeave'
		    | 'BufWipeout'
		    | 'BufWrite'
		    | 'BufWriteCmd'
		    | 'BufWritePost'
		    | 'BufWritePre'
		    | 'ChanInfo'
		    | 'ChanOpen'
		    | 'CmdUndefined'
		    | 'CmdlineChanged'
		    | 'CmdlineEnter'
		    | 'CmdlineLeave'
		    | 'CmdlineLeavePre'
		    | 'CmdwinEnter'
		    | 'CmdwinLeave'
		    | 'ColorScheme'
		    | 'ColorSchemePre'
		    | 'CompleteChanged'
		    | 'CompleteDone'
		    | 'CompleteDonePre'
		    | 'CursorHold'
		    | 'CursorHoldI'
		    | 'CursorMoved'
		    | 'CursorMovedC'
		    | 'CursorMovedI'
		    | 'DiagnosticChanged'
		    | 'DiffUpdated'
		    | 'DirChanged'
		    | 'DirChangedPre'
		    | 'EncodingChanged'
		    | 'ExitPre'
		    | 'FileAppendCmd'
		    | 'FileAppendPost'
		    | 'FileAppendPre'
		    | 'FileChangedRO'
		    | 'FileChangedShell'
		    | 'FileChangedShellPost'
		    | 'FileEncoding'
		    | 'FileReadCmd'
		    | 'FileReadPost'
		    | 'FileReadPre'
		    | 'FileType'
		    | 'FileWriteCmd'
		    | 'FileWritePost'
		    | 'FileWritePre'
		    | 'FilterReadPost'
		    | 'FilterReadPre'
		    | 'FilterWritePost'
		    | 'FilterWritePre'
		    | 'FocusGained'
		    | 'FocusLost'
		    | 'FuncUndefined'
		    | 'GUIEnter'
		    | 'GUIFailed'
		    | 'InsertChange'
		    | 'InsertCharPre'
		    | 'InsertEnter'
		    | 'InsertLeave'
		    | 'InsertLeavePre'
		    | 'LspAttach'
		    | 'LspDetach'
		    | 'LspNotify'
		    | 'LspProgress'
		    | 'LspRequest'
		    | 'LspTokenUpdate'
		    | 'MarkSet'
		    | 'MenuPopup'
		    | 'ModeChanged'
		    | 'OptionSet'
		    | 'PackChanged'
		    | 'PackChangedPre'
		    | 'Progress'
		    | 'QuickFixCmdPost'
		    | 'QuickFixCmdPre'
		    | 'QuitPre'
		    | 'RecordingEnter'
		    | 'RecordingLeave'
		    | 'RemoteReply'
		    | 'SafeState'
		    | 'SearchWrapped'
		    | 'SessionLoadPost'
		    | 'SessionLoadPre'
		    | 'SessionWritePost'
		    | 'ShellCmdPost'
		    | 'ShellFilterPost'
		    | 'Signal'
		    | 'SourceCmd'
		    | 'SourcePost'
		    | 'SourcePre'
		    | 'SpellFileMissing'
		    | 'StdinReadPost'
		    | 'StdinReadPre'
		    | 'SwapExists'
		    | 'Syntax'
		    | 'TabClosed'
		    | 'TabClosedPre'
		    | 'TabEnter'
		    | 'TabLeave'
		    | 'TabNew'
		    | 'TabNewEntered'
		    | 'TermChanged'
		    | 'TermClose'
		    | 'TermEnter'
		    | 'TermLeave'
		    | 'TermOpen'
		    | 'TermRequest'
		    | 'TermResponse'
		    | 'TextChanged'
		    | 'TextChangedI'
		    | 'TextChangedP'
		    | 'TextChangedT'
		    | 'TextYankPost'
		    | 'UIEnter'
		    | 'UILeave'
		    | 'User'
		    | 'VimEnter'
		    | 'VimLeave'
		    | 'VimLeavePre'
		    | 'VimResized'
		    | 'VimResume'
		    | 'VimSuspend'
		    | 'WinClosed'
		    | 'WinEnter'
		    | 'WinLeave'
		    | 'WinNew'
		    | 'WinNewPre'
		    | 'WinResized'
		    | 'WinScrolled'
		```
		
		See: [vim.api.nvim_del_autocmd](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#1084#9)
	**/
	inline static function nvim_create_autocmd(event:haxe.extern.EitherType<nvim.type.vim.api.keyset.Events, lua.Table<Int, nvim.type.vim.api.keyset.Events>>, opts:nvim.type.vim.api.keyset.CreateAutocmd):Int {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.CreateAutocmd> = opts;
		return __nvim_create_autocmd(event, opts);
	}

	/**
		 Creates a new, empty, unnamed buffer.
		
		@*param* `listed` — Sets 'buflisted'
		
		@*param* `scratch` — Creates a "throwaway" `scratch-buffer` for temporary work
		
		 (always 'nomodified'). Also sets 'nomodeline' on the buffer.
		
		@*return* — Buffer id, or 0 on error
		
		
		See: ~buf_open_scratch~
	**/
	static function nvim_create_buf(listed:Bool, scratch:Bool):Int;

	/**
		 Creates a new namespace or gets an existing one. [namespace](file:///usr/local/share/nvim/runtime/lua/vim/_meta)
		
		 Namespaces are used for buffer highlights and virtual text, see
		 `nvim_buf_set_extmark()`.
		
		 Namespaces can be named or anonymous. If `name` matches an existing
		 namespace, the associated id is returned. If `name` is an empty string
		 a new, anonymous namespace is created.
		
		@*param* `name` — Namespace name or empty string
		
		@*return* — Namespace id
	**/
	static function nvim_create_namespace(name:String):Int;

	@:native("nvim_create_user_command")
	private static function __nvim_create_user_command(name:String, cmd:haxe.extern.EitherType<String, (args:nvim.type.vim.api.keyset.create_user_command.CommandArgs) -> Dynamic>, opts:nvim.type.vim.api.keyset.UserCommand):Dynamic;

	/**
		 Creates a global `user-commands` command.
		
		 For Lua usage see `lua-guide-commands-create`.
		
		 Example:
		
		 ```vim
		 :call nvim_create_user_command('SayHello', 'echo "Hello world!"', {'bang': v:true})
		 :SayHello
		 Hello world!
		 ```
		
		@*param* `name` — Command name. First char must be uppercase.
		
		@*param* `cmd` — Command or Lua function, executed when the command is invoked. Lua function
		
		 receives a table with keys:
		 - args: (string) Args passed to the command, if any. [<args>]
		 - bang: (boolean) true if the command was executed with "!". [<bang>]
		 - count: (number) Count, if any. [<count>]
		 - fargs: (table) Args split by unescaped whitespace (when more than one arg is
		   allowed), if any. [<f-args>]
		 - line1: (number) Start of the command range. [<line1>]
		 - line2: (number) End of the command range. [<line2>]
		 - mods: (string) Command modifiers (unstructured string), if any. [<mods>]
		 - name: (string) Command name.
		 - nargs: (string) Number of arguments allowed by the command. `:command-nargs`
		 - range: (number) Number of items in the command range: 0, 1, or 2. [<range>]
		 - reg: (string) Register name, if any. [<reg>]
		 - smods: (table) Command modifiers (structured), same as "mods" in `nvim_parse_cmd()`.
		
		@*param* `opts` — Optional flags:
		
		 - `addr` `:command-addr`
		 - `complete` `:command-complete` command or function `:command-completion-customlist`.
		 - `count` `:command-count`
		 - `desc` (string) Command description.
		 - `force` (boolean, default true) Override the existing definition, if any.
		 - `nargs` Number of arguments allowed by the command. `:command-nargs`
		 - `preview` (function) Preview handler for 'inccommand'. `:command-preview`
		 - `range` `:command-range`
		 - boolean `command-attributes` such as `:command-bang` or `:command-bar` (but
		   not `:command-buffer`, use `nvim_buf_create_user_command()` instead).
	**/
	inline static function nvim_create_user_command(name:String, cmd:haxe.extern.EitherType<String, (args:nvim.type.vim.api.keyset.create_user_command.CommandArgs) -> Dynamic>, opts:nvim.type.vim.api.keyset.UserCommand):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.UserCommand> = opts;
		return __nvim_create_user_command(name, cmd, opts);
	}

	/**
		 Delete an autocommand group by id.
		
		 To get a group id one can use `nvim_get_autocmds()`.
		
		 NOTE: behavior differs from `:augroup-delete`. When deleting a group, autocommands contained in
		 this group will also be deleted and cleared. This group will no longer exist.
		
		@*param* `id` — Group id.
		
		See:
		  * [vim.api.nvim_del_augroup_by_name](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#1079#9)
		  * [vim.api.nvim_create_augroup](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#941#9)
	**/
	static function nvim_del_augroup_by_id(id:Int):Dynamic;

	/**
		 Delete an autocommand group by name.
		
		 NOTE: behavior differs from `:augroup-delete`. When deleting a group, autocommands contained in
		 this group will also be deleted and cleared. This group will no longer exist.
		 @see `:help autocmd-groups`
		
		@*param* `name` — Group name.
	**/
	static function nvim_del_augroup_by_name(name:String):Dynamic;

	/**
		 Deletes an autocommand by id.
		
		@*param* `id` — Autocommand id returned by `nvim_create_autocmd()`
	**/
	static function nvim_del_autocmd(id:Int):Dynamic;

	/**
		 Deletes the current line.
	**/
	static function nvim_del_current_line():Dynamic;

	/**
		 Unmaps a global `mapping` for the given mode.
		
		 To unmap a buffer-local mapping, use `nvim_buf_del_keymap()`.
		
		See: [vim.api.nvim_set_keymap](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#2309#9)
	**/
	static function nvim_del_keymap(mode:String, lhs:String):Dynamic;

	/**
		 Deletes an uppercase/file named mark. See `mark-motions`.
		
		 Note:
		 Lowercase name (or other buffer-local mark) is an error.
		
		@*param* `name` — Mark name
		
		@*return* — true if the mark was deleted, else false.
		
		See:
		  * [vim.api.nvim_buf_del_mark](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#337#9)
		  * [vim.api.nvim_get_mark](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#1474#9)
	**/
	static function nvim_del_mark(name:String):Bool;

	/**
		 Delete a user-defined command.
		
		@*param* `name` — Name of the command to delete.
	**/
	static function nvim_del_user_command(name:String):Dynamic;

	/**
		 Removes a global (g:) variable.
		
		@*param* `name` — Variable name
	**/
	static function nvim_del_var(name:String):Dynamic;

	@:native("nvim_echo")
	private static function __nvim_echo(chunks:lua.Table<Int, { var 1 : String; @:optional
	var 2 : Null<haxe.extern.EitherType<String, Int>>; }>, history:Bool, opts:nvim.type.vim.api.keyset.EchoOpts):haxe.extern.EitherType<String, Int>;

	/**
		 Prints a message given by a list of `[text, hl_group]` "chunks". Emits a `Progress` event if
		 `kind='progress'`.
		
		 Returns a message-id, which can be given in later calls to update an existing message. The
		 message-id is an autogenerated integer, or a user-defined string. The id "address space" is
		 global, so plugins specifying a string id should use qualified names such as "my.msg.id" to
		 avoid unintentional conflicts.
		
		 Example:
		 ```lua
		 vim.api.nvim_echo({ { 'chunk1-line1\nchunk1-line2\n' }, { 'chunk2-line1' } }, true, {})
		 ```
		
		@*param* `chunks` — List of `[text, hl_group]` pairs, where each is a `text` string highlighted by
		
		 the (optional) name or ID `hl_group`.
		
		@*param* `history` — if true, add to `message-history`.
		
		@*param* `opts` — Optional parameters.
		
		 - data (`table?`) Dict of arbitrary data, available in `Progress` `event-data`.
		 - err (`boolean?`)  Treat the message like `:echoerr`. Sets `hl_group` to `hl-ErrorMsg` by default.
		 - id (`integer|string?`) Message-id returned by a previous `nvim_echo` call, or
		   a user-defined id (string). If existing message has this id, it will be updated
		   instead of creating a new message.
		 - kind (`string?`) Decides the `ui-messages` kind in the emitted message. Set "progress"
		   to emit a `progress-message`.
		 - percent (`integer?`) `progress-message` percentage.
		 - source (`string?`) `progress-message` source.
		 - status (`string?`) `progress-message` status:
		   - "success": Process completed successfully.
		   - "running": Process is ongoing.
		   - "failed": Process failed.
		   - "cancel": Process should be cancelled. Progress owner must handle the `Progress`
		     event to perform the cancellation.
		 - title (`string?`) Message title. Only for `progress-message` currently.
		 - verbose (`boolean?`) Message is controlled by the 'verbose' option. `nvim -V3log` will write the
		   message to the "log" file instead of standard output.
		
		@*return* — Message-id, or -1 if message wasn't shown.
	**/
	inline static function nvim_echo(chunks:Array<{ var 1 : String; @:optional
	var 2 : Null<haxe.extern.EitherType<String, Int>>; }>, history:Bool, opts:nvim.type.vim.api.keyset.EchoOpts):haxe.extern.EitherType<String, Int> {
		final chunks:nvim.helper.Native.LuaArray<{ var 1 : String; @:optional
var 2 : Null<haxe.extern.EitherType<String, Int>>; }> = chunks;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.EchoOpts> = opts;
		return __nvim_echo(chunks, history, opts);
	}

	@:deprecated
	static function nvim_err_write(str:String):Dynamic;

	@:deprecated
	static function nvim_err_writeln(str:String):Dynamic;

	/**
		 Evaluates a Vimscript `expression`. Dicts and Lists are recursively expanded.
		
		 On execution error: fails with Vimscript error, updates v:errmsg.
		
		@*param* `expr` — Vimscript expression string
		
		@*return* — Evaluation result or expanded object
	**/
	static function nvim_eval(expr:String):Any;

	@:native("nvim_eval_statusline")
	private static function __nvim_eval_statusline(str:String, opts:nvim.type.vim.api.keyset.EvalStatusline):haxe.extern.EitherType<nvim.type.Dict, nvim.type.vim.api.keyset.EvalStatuslineRet>;

	/**
		 Evaluates statusline string.
		
		@*param* `str` — Statusline string (see 'statusline').
		
		@*param* `opts` — Optional parameters.
		
		 - fillchar: (string) Character to fill blank spaces in the statusline (see
		                      'fillchars'). Treated as single-width even if it isn't.
		 - highlights: (boolean) Return highlight information.
		 - maxwidth: (number) Maximum width of statusline.
		 - use_statuscol_lnum: (number) Evaluate statuscolumn for this line number instead of statusline.
		 - use_tabline: (boolean) Evaluate tabline instead of statusline. When true, {winid}
		                          is ignored. Mutually exclusive with {use_winbar}.
		 - use_winbar: (boolean) Evaluate winbar instead of statusline.
		 - winid: (number) `window-ID` of the window to use as context for statusline.
		     - start: (number) Byte index (0-based) of first character that uses the highlight.
		     - group: (string) Deprecated. Use `groups` instead.
		     - groups: (array) Names of stacked highlight groups (highest priority last).
	**/
	inline static function nvim_eval_statusline(str:String, opts:nvim.type.vim.api.keyset.EvalStatusline):haxe.extern.EitherType<nvim.type.Dict, nvim.type.vim.api.keyset.EvalStatuslineRet> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.EvalStatusline> = opts;
		return __nvim_eval_statusline(str, opts);
	}

	/**
		See: [vim.api.nvim_exec2](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#1223#9)
	**/
	@:deprecated
	static function nvim_exec(src:String, output:Bool):String;

	@:native("nvim_exec2")
	private static function __nvim_exec2(src:String, opts:nvim.type.vim.api.keyset.ExecOpts):lua.Table.AnyTable;

	/**
		 Executes Vimscript (multiline block of Ex commands), like anonymous
		 `:source`.
		
		 Unlike `nvim_command()` this function supports heredocs, script-scope (s:),
		 etc.
		
		 On execution error: fails with Vimscript error, updates v:errmsg.
		
		
		 @see `:help execute()`
		
		@*param* `src` — Vimscript code
		
		@*param* `opts` — Optional parameters.
		
		 - output: (boolean, default false) Whether to capture and return
		           all (non-error, non-shell `:!`) output.
		
		@*return* — Dict containing information about execution, with these keys:
		
		 - output: (string|nil) Output if `opts.output` is true.
		See:
		  * [vim.api.nvim_command](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#918#9)
		  * [vim.api.nvim_cmd](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#908#9)
	**/
	inline static function nvim_exec2(src:String, opts:nvim.type.vim.api.keyset.ExecOpts):lua.Table.AnyTable {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.ExecOpts> = opts;
		return __nvim_exec2(src, opts);
	}

	@:native("nvim_exec_autocmds")
	private static function __nvim_exec_autocmds(event:haxe.extern.EitherType<nvim.type.vim.api.keyset.Events, lua.Table<Int, nvim.type.vim.api.keyset.Events>>, opts:nvim.type.vim.api.keyset.ExecAutocmds):Dynamic;

	/**
		 Executes handlers for {event} that match the corresponding {opts} query. `autocmd-execute`
		 @see `:help :doautocmd`
		
		@*param* `event` — Event(s) to execute.
		
		@*param* `opts` — Optional filters:
		
		 - buf (`integer?`) Buffer id `autocmd-buflocal`. Not allowed with {pattern}.
		 - data (`any`): Arbitrary data passed to the callback. See `nvim_create_autocmd()`.
		 - group (`string|integer?`) Group name or id to match against. `autocmd-groups`.
		 - modeline (`boolean?`, default: true) Process the modeline after the autocommands
		   [<nomodeline>].
		 - pattern (`string|array?`, default: current file name) `autocmd-pattern`. Not allowed with {buf}.
		
		```lua
		event:
		    | 'BufAdd'
		    | 'BufCreate'
		    | 'BufDelete'
		    | 'BufEnter'
		    | 'BufFilePost'
		    | 'BufFilePre'
		    | 'BufHidden'
		    | 'BufLeave'
		    | 'BufModifiedSet'
		    | 'BufNew'
		    | 'BufNewFile'
		    | 'BufRead'
		    | 'BufReadCmd'
		    | 'BufReadPost'
		    | 'BufReadPre'
		    | 'BufUnload'
		    | 'BufWinEnter'
		    | 'BufWinLeave'
		    | 'BufWipeout'
		    | 'BufWrite'
		    | 'BufWriteCmd'
		    | 'BufWritePost'
		    | 'BufWritePre'
		    | 'ChanInfo'
		    | 'ChanOpen'
		    | 'CmdUndefined'
		    | 'CmdlineChanged'
		    | 'CmdlineEnter'
		    | 'CmdlineLeave'
		    | 'CmdlineLeavePre'
		    | 'CmdwinEnter'
		    | 'CmdwinLeave'
		    | 'ColorScheme'
		    | 'ColorSchemePre'
		    | 'CompleteChanged'
		    | 'CompleteDone'
		    | 'CompleteDonePre'
		    | 'CursorHold'
		    | 'CursorHoldI'
		    | 'CursorMoved'
		    | 'CursorMovedC'
		    | 'CursorMovedI'
		    | 'DiagnosticChanged'
		    | 'DiffUpdated'
		    | 'DirChanged'
		    | 'DirChangedPre'
		    | 'EncodingChanged'
		    | 'ExitPre'
		    | 'FileAppendCmd'
		    | 'FileAppendPost'
		    | 'FileAppendPre'
		    | 'FileChangedRO'
		    | 'FileChangedShell'
		    | 'FileChangedShellPost'
		    | 'FileEncoding'
		    | 'FileReadCmd'
		    | 'FileReadPost'
		    | 'FileReadPre'
		    | 'FileType'
		    | 'FileWriteCmd'
		    | 'FileWritePost'
		    | 'FileWritePre'
		    | 'FilterReadPost'
		    | 'FilterReadPre'
		    | 'FilterWritePost'
		    | 'FilterWritePre'
		    | 'FocusGained'
		    | 'FocusLost'
		    | 'FuncUndefined'
		    | 'GUIEnter'
		    | 'GUIFailed'
		    | 'InsertChange'
		    | 'InsertCharPre'
		    | 'InsertEnter'
		    | 'InsertLeave'
		    | 'InsertLeavePre'
		    | 'LspAttach'
		    | 'LspDetach'
		    | 'LspNotify'
		    | 'LspProgress'
		    | 'LspRequest'
		    | 'LspTokenUpdate'
		    | 'MarkSet'
		    | 'MenuPopup'
		    | 'ModeChanged'
		    | 'OptionSet'
		    | 'PackChanged'
		    | 'PackChangedPre'
		    | 'Progress'
		    | 'QuickFixCmdPost'
		    | 'QuickFixCmdPre'
		    | 'QuitPre'
		    | 'RecordingEnter'
		    | 'RecordingLeave'
		    | 'RemoteReply'
		    | 'SafeState'
		    | 'SearchWrapped'
		    | 'SessionLoadPost'
		    | 'SessionLoadPre'
		    | 'SessionWritePost'
		    | 'ShellCmdPost'
		    | 'ShellFilterPost'
		    | 'Signal'
		    | 'SourceCmd'
		    | 'SourcePost'
		    | 'SourcePre'
		    | 'SpellFileMissing'
		    | 'StdinReadPost'
		    | 'StdinReadPre'
		    | 'SwapExists'
		    | 'Syntax'
		    | 'TabClosed'
		    | 'TabClosedPre'
		    | 'TabEnter'
		    | 'TabLeave'
		    | 'TabNew'
		    | 'TabNewEntered'
		    | 'TermChanged'
		    | 'TermClose'
		    | 'TermEnter'
		    | 'TermLeave'
		    | 'TermOpen'
		    | 'TermRequest'
		    | 'TermResponse'
		    | 'TextChanged'
		    | 'TextChangedI'
		    | 'TextChangedP'
		    | 'TextChangedT'
		    | 'TextYankPost'
		    | 'UIEnter'
		    | 'UILeave'
		    | 'User'
		    | 'VimEnter'
		    | 'VimLeave'
		    | 'VimLeavePre'
		    | 'VimResized'
		    | 'VimResume'
		    | 'VimSuspend'
		    | 'WinClosed'
		    | 'WinEnter'
		    | 'WinLeave'
		    | 'WinNew'
		    | 'WinNewPre'
		    | 'WinResized'
		    | 'WinScrolled'
		```
	**/
	inline static function nvim_exec_autocmds(event:haxe.extern.EitherType<nvim.type.vim.api.keyset.Events, lua.Table<Int, nvim.type.vim.api.keyset.Events>>, opts:nvim.type.vim.api.keyset.ExecAutocmds):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.ExecAutocmds> = opts;
		return __nvim_exec_autocmds(event, opts);
	}

	/**
		 Sends input-keys to Nvim, subject to various quirks controlled by `mode`
		 flags. This is a blocking call, unlike `nvim_input()`.
		
		 On execution error: does not fail, but updates v:errmsg.
		
		 To input sequences like [<C-o>] use `nvim_replace_termcodes()` (typically
		 with escape_ks=false) to replace `keycodes`, then pass the result to
		 nvim_feedkeys().
		
		 Example:
		
		 ```vim
		 :let key = nvim_replace_termcodes("<C-o>", v:true, v:false, v:true)
		 :call nvim_feedkeys(key, 'n', v:false)
		 ```
		
		@*param* `keys` — to be typed
		
		@*param* `mode` — behavior flags, see `feedkeys()`
		
		@*param* `escape_ks` — If true, escape K_SPECIAL bytes in `keys`.
		
		 This should be false if you already used
		 `nvim_replace_termcodes()`, and true otherwise.
		See:
		  * ~feedkeys~ ()
		  * ~vim_strsave_escape_ks~
	**/
	static function nvim_feedkeys(keys:String, mode:String, escape_ks:Bool):Dynamic;

	/**
		 Gets the option information for all options.
		
		 The dict has the full option names as keys and option metadata dicts as detailed at
		 `nvim_get_option_info2()`.
		
		
		@*return* — dict of all options
		
		See: [vim.api.nvim_get_commands](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#1373#9)
	**/
	static function nvim_get_all_options_info():lua.Table.AnyTable;

	@:native("nvim_get_autocmds")
	private static function __nvim_get_autocmds(opts:nvim.type.vim.api.keyset.GetAutocmds):lua.Table<Int, nvim.type.vim.api.keyset.get_autocmds.Ret>;

	/**
		 Gets all autocommands matching ALL criteria in the {opts} query.
		
		 Note: When multiple patterns or events are provided they have "OR" semantics (any combination
		 is matched).
		
		 Examples:
		
		 ```lua
		 -- Matches all criteria
		 autocommands = vim.api.nvim_get_autocmds({
		   group = 'MyGroup',
		   event = {'BufEnter', 'BufWinEnter'},
		   pattern = {'*.c', '*.h'}
		 })
		
		 -- All commands from one group
		 autocommands = vim.api.nvim_get_autocmds({
		   group = 'MyGroup',
		 })
		 ```
		
		@*param* `opts` — Dict with at least one of these keys:
		
		 - buf: (`integer[]|integer?`) Buffer id or list of buffer ids, for buffer-local autocommands
		   `autocmd-buflocal`. Not allowed with {pattern}.
		 - event: (`vim.api.keyset.events|vim.api.keyset.events[]?`) Event(s) to match `autocmd-events`.
		 - group: (`string|table?`) Group name or id to match.
		 - id: (`integer?`) Autocommand ID to match.
		 - pattern: (`string|table?`) Pattern(s) to match `autocmd-pattern`. Not allowed with {buf}.
		
		@*return* — Array of matching autocommands, where each item has:
		
		 - buf (`integer?`): Buffer id (only for |autocmd-buffer-local|).
		 - buflocal (`boolean?`): true if the autocommand is buffer-local |autocmd-buffer-local|.
		 - callback: (`function|string?`): Event handler: a Lua function or Vimscript function name.
		 - command: (`string`) Event handler: an Ex-command. Empty if a `callback` is set.
		 - desc: (`string`) Description.
		 - event: (`vim.api.keyset.events`) Event name(s).
		 - group: (`integer`) Group id.
		 - group_name: (`string`) Group name.
		 - id: (`integer`) Autocommand id (only when defined with the API).
		 - once: (`boolean`) true if |autocmd-once| was set.
		 - pattern: (`string`) Autocommand pattern.
	**/
	inline static function nvim_get_autocmds(opts:nvim.type.vim.api.keyset.GetAutocmds):lua.Table<Int, nvim.type.vim.api.keyset.get_autocmds.Ret> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.GetAutocmds> = opts;
		return __nvim_get_autocmds(opts);
	}

	/**
		 Gets information about a channel.
		
		 See `nvim_list_uis()` for an example of how to get channel info.
		
		@*param* `chan` — channel_id, or 0 for current channel
		
		@*return* — Channel info dict with these keys:
		
		 - "id"       Channel id.
		 - "argv"     (optional) Job arguments list.
		 - "stream"   Stream underlying the channel.
		      - "stdio"      stdin and stdout of this Nvim instance
		      - "stderr"     stderr of this Nvim instance
		      - "socket"     TCP/IP socket or named pipe
		      - "job"        Job with communication over its stdio.
		 - "mode"     How data received on the channel is interpreted.
		      - "bytes"      Send and receive raw bytes.
		      - "terminal"   |terminal| instance interprets ASCII sequences.
		      - "rpc"        |RPC| communication on the channel is active.
		 - "pty"      (optional) Name of pseudoterminal. On a POSIX system this is a device path like
		              "/dev/pts/1". If unknown, the key will still be present if a pty is used (e.g.
		              for conpty on Windows).
		 - "buf"      (optional) Buffer connected to |terminal| instance.
		 - "buffer"   (optional) Deprecated alias for `buf`.
		 - "client"   (optional) Info about the peer (client on the other end of the channel), as set
		              by |nvim_set_client_info()|.
		 - "exitcode" (optional) Exit code of the |terminal| process.
	**/
	static function nvim_get_chan_info(chan:Int):lua.Table.AnyTable;

	/**
		 Returns the 24-bit RGB value of a `nvim_get_color_map()` color name or
		 "#rrggbb" hexadecimal string.
		
		 Example:
		
		 ```vim
		 :echo nvim_get_color_by_name("Pink")
		 :echo nvim_get_color_by_name("#cbcbcb")
		 ```
		
		@*param* `name` — Color name or "#rrggbb" string
		
		@*return* — 24-bit RGB value, or -1 for invalid argument.
	**/
	static function nvim_get_color_by_name(name:String):Int;

	/**
		 Returns a map of color names and RGB values.
		
		 Keys are color names (e.g. "Aqua") and values are 24-bit RGB color values
		 (e.g. 65535).
		
		@*return* — Map of color names and RGB values.
	**/
	static function nvim_get_color_map():lua.Table.AnyTable;

	@:native("nvim_get_commands")
	private static function __nvim_get_commands(opts:nvim.type.vim.api.keyset.GetCommands):lua.Table.AnyTable;

	/**
		 Gets a map of global (non-buffer-local) Ex commands.
		
		 Currently only `user-commands` are supported, not builtin Ex commands.
		
		
		@*param* `opts` — Optional parameters. Currently only supports
		
		 {"builtin":false}
		
		@*return* — Map of maps describing commands.
		
		See: [vim.api.nvim_get_all_options_info](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#1270#9)
	**/
	inline static function nvim_get_commands(opts:nvim.type.vim.api.keyset.GetCommands):lua.Table.AnyTable {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.GetCommands> = opts;
		return __nvim_get_commands(opts);
	}

	@:native("nvim_get_context")
	private static function __nvim_get_context(opts:nvim.type.vim.api.keyset.Context):lua.Table.AnyTable;

	/**
		 Gets a map of the current editor state.
		
		@*param* `opts` — Optional parameters.
		
		 - types:  List of `context-types` ("regs", "jumps", "bufs",
		   "gvars", …) to gather, or empty for "all".
		
		@*return* — map of global |context|.
	**/
	inline static function nvim_get_context(opts:nvim.type.vim.api.keyset.Context):lua.Table.AnyTable {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.Context> = opts;
		return __nvim_get_context(opts);
	}

	/**
		 Gets the current buffer.
		
		@*return* — Buffer id
	**/
	static function nvim_get_current_buf():Int;

	/**
		 Gets the current line.
		
		@*return* — Current line string
	**/
	static function nvim_get_current_line():String;

	/**
		 Gets the current tabpage.
		
		@*return* — |tab-ID|
	**/
	static function nvim_get_current_tabpage():Int;

	/**
		 Gets the current window.
		
		@*return* — |window-ID|
	**/
	static function nvim_get_current_win():Int;

	@:native("nvim_get_hl")
	private static function __nvim_get_hl(ns_id:Int, opts:nvim.type.vim.api.keyset.GetHighlight):nvim.type.vim.api.keyset.GetHlInfo;

	/**
		 Gets all or specific highlight groups in a namespace.
		
		 Note:
		 When the `link` attribute is defined in the highlight definition
		 map, other attributes will not be taking effect (see |:hi-link|).
		
		
		@*param* `ns_id` — Get highlight groups for namespace ns_id `nvim_get_namespaces()`.
		
		 Use 0 to get global highlight groups `:highlight`.
		
		@*param* `opts` — Options dict:
		
		 - create: (boolean, default true) When highlight group doesn't exist create it.
		 - id: (integer) Get a highlight definition by id.
		 - link: (boolean, default true) Show linked group name instead of effective definition `:hi-link`.
		 - name: (string) Get a highlight definition by name.
		
		@*return* — Highlight groups as a map from group name to a highlight definition map as in |nvim_set_hl()|,
		
		 or only a single highlight definition map if requested by name or id.
	**/
	inline static function nvim_get_hl(ns_id:Int, opts:nvim.type.vim.api.keyset.GetHighlight):nvim.type.vim.api.keyset.GetHlInfo {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.GetHighlight> = opts;
		return __nvim_get_hl(ns_id, opts);
	}

	/**
		See: [vim.api.nvim_get_hl_by_name](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#1433#9)
	**/
	@:deprecated
	static function nvim_get_hl_by_id(hl_id:Int, rgb:Bool):lua.Table.AnyTable;

	/**
		See: [vim.api.nvim_get_hl_by_id](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#1426#9)
	**/
	@:deprecated
	static function nvim_get_hl_by_name(name:String, rgb:Bool):lua.Table.AnyTable;

	/**
		 Gets a highlight group by name
		
		 similar to `hlID()`, but allocates a new ID if not present.
	**/
	static function nvim_get_hl_id_by_name(name:String):Int;

	@:native("nvim_get_hl_ns")
	private static function __nvim_get_hl_ns(opts:nvim.type.vim.api.keyset.GetNs):Int;

	/**
		 Gets the active highlight namespace.
		
		@*param* `opts` — Optional parameters
		
		 - winid: (number) `window-ID` for retrieving a window's highlight
		   namespace. A value of -1 is returned when `nvim_win_set_hl_ns()`
		   has not been called for the window (or was called with a namespace
		   of -1).
		
		@*return* — Namespace id, or -1
	**/
	inline static function nvim_get_hl_ns(opts:nvim.type.vim.api.keyset.GetNs):Int {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.GetNs> = opts;
		return __nvim_get_hl_ns(opts);
	}

	/**
		 Gets a list of global (non-buffer-local) `mapping` definitions.
		
		@*param* `mode` — Mode short-name ("n", "i", "v", ...)
		
		@*return* — Array of |maparg()|-like dictionaries describing mappings.
		
		 The "buf" key is always zero.
	**/
	static function nvim_get_keymap(mode:String):lua.Table<Int, nvim.type.vim.api.keyset.GetKeymap>;

	@:native("nvim_get_mark")
	private static function __nvim_get_mark(name:String, opts:nvim.type.vim.api.keyset.Empty):{ var 1 : Int; var 2 : Int; var 3 : Int; var 4 : String; };

	/**
		 Returns a `(row, col, buffer, buffername)` tuple representing the position
		 of the uppercase/file named mark. "End of line" column position is returned
		 as `v:maxcol` (big number). See `mark-motions`.
		
		 Marks are (1,0)-indexed. `api-indexing`
		
		 Note:
		 Lowercase name (or other buffer-local mark) is an error.
		
		@*param* `name` — Mark name
		
		@*param* `opts` — Optional parameters. Reserved for future use.
		
		@*return* — 4-tuple (row, col, buffer, buffername), (0, 0, 0, '') if the mark is
		
		 not set.
		See:
		  * [vim.api.nvim_buf_set_mark](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#774#9)
		  * [vim.api.nvim_del_mark](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#1108#9)
	**/
	inline static function nvim_get_mark(name:String, opts:nvim.type.vim.api.keyset.Empty):{ var 1 : Int; var 2 : Int; var 3 : Int; var 4 : String; } {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.Empty> = opts;
		return __nvim_get_mark(name, opts);
	}

	/**
		 Gets the current mode. `mode()`
		 "blocking" is true if Nvim is waiting for input.
		
		@*return* — Dict { "mode": String, "blocking": Boolean }
	**/
	static function nvim_get_mode():nvim.type.vim.api.keyset.GetMode;

	/**
		 Gets existing, non-anonymous `namespace`s.
		
		@*return* — dict that maps from names to namespace ids.
	**/
	static function nvim_get_namespaces():lua.Table.AnyTable;

	@:deprecated
	static function nvim_get_option(name:String):Any;

	@:deprecated
	static function nvim_get_option_info(name:String):nvim.type.vim.api.keyset.GetOptionInfo;

	@:native("nvim_get_option_info2")
	private static function __nvim_get_option_info2(name:String, opts:nvim.type.vim.api.keyset.Option):nvim.type.vim.api.keyset.GetOptionInfo;

	/**
		 Gets the option information for one option from arbitrary buffer or window
		
		 Resulting dict has keys:
		 - name: Name of the option (like 'filetype')
		 - shortname: Shortened name of the option (like 'ft')
		 - type: type of option ("string", "number" or "boolean")
		 - default: The default value for the option
		 - was_set: Whether the option was set.
		
		 - last_set_sid: Last set script id (if any)
		 - last_set_linenr: line number where option was set
		 - last_set_chan: Channel where option was set (0 for local)
		
		 - scope: one of "global", "win", or "buf"
		 - global_local: whether win or buf option has a global value
		
		 - commalist: List of comma separated values
		 - flaglist: List of single char flags
		
		 When {scope} is not provided, the last set information applies to the local
		 value in the current buffer or window if it is available, otherwise the
		 global value information is returned. This behavior can be disabled by
		 explicitly specifying {scope} in the {opts} table.
		
		@*param* `name` — Option name
		
		@*param* `opts` — Optional parameters
		
		 - buf: Buffer number. Used for getting buffer local options.
		        Implies {scope} is "local".
		 - scope: One of "global" or "local". Analogous to
		 `:setglobal` and `:setlocal`, respectively.
		 - win: `window-ID`. Used for getting window local options.
		
		@*return* — Option Information
	**/
	inline static function nvim_get_option_info2(name:String, opts:nvim.type.vim.api.keyset.Option):nvim.type.vim.api.keyset.GetOptionInfo {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.Option> = opts;
		return __nvim_get_option_info2(name, opts);
	}

	@:native("nvim_get_option_value")
	private static function __nvim_get_option_value(name:String, opts:nvim.type.vim.api.keyset.Option):Any;

	/**
		 Gets the value of an option. The behavior of this function matches that of
		 `:set`: the local value of an option is returned if it exists; otherwise,
		 the global value is returned. Local values always correspond to the current
		 buffer or window, unless "buf" or "win" is set in {opts}.
		
		@*param* `name` — Option name
		
		@*param* `opts` — Optional parameters
		
		 - buf: Buffer number. Used for getting buffer local options.
		        Implies {scope} is "local".
		 - filetype: `filetype`. Used to get the default option for a
		   specific filetype. Cannot be used with any other option.
		   Note: this will trigger `ftplugin` and all `FileType`
		   autocommands for the corresponding filetype.
		 - scope: One of "global" or "local". Analogous to
		 `:setglobal` and `:setlocal`, respectively.
		 - win: `window-ID`. Used for getting window local options.
		
		@*return* — Option value
	**/
	inline static function nvim_get_option_value(name:String, opts:nvim.type.vim.api.keyset.Option):Any {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.Option> = opts;
		return __nvim_get_option_value(name, opts);
	}

	/**
		 Gets info describing process `pid`.
		
		@*return* — Map of process properties, or NIL if process not found.
	**/
	static function nvim_get_proc(pid:Int):Any;

	/**
		 Gets the immediate children of process `pid`.
		
		@*return* — Array of child process ids, empty if process not found.
	**/
	static function nvim_get_proc_children(pid:Int):lua.Table<Int, Any>;

	/**
		 Finds files in runtime directories, in 'runtimepath' order.
		
		 "name" can contain wildcards. For example
		 `nvim_get_runtime_file("colors/*.{vim,lua}", true)` will return all color
		 scheme files. Always use forward slashes (/) in the search pattern for
		 subdirectories regardless of platform.
		
		 It is not an error to not find any files. An empty array is returned then.
		
		@*param* `name` — pattern of files to search for
		
		@*param* `all` — whether to return all matches or only the first
		
		@*return* — list of absolute paths to the found files
	**/
	static function nvim_get_runtime_file(name:String, all:Bool):lua.Table<Int, String>;

	/**
		 Gets a global (g:) variable.
		
		@*param* `name` — Variable name
		
		@*return* — Variable value
	**/
	static function nvim_get_var(name:String):Any;

	/**
		 Gets a v: variable.
		
		@*param* `name` — Variable name
		
		@*return* — Variable value
	**/
	static function nvim_get_vvar(name:String):Any;

	/**
		 Queues raw user-input. Unlike `nvim_feedkeys()`, this uses a low-level input buffer and the call
		 is non-blocking (input is processed asynchronously by the eventloop).
		
		 To input blocks of text, `nvim_paste()` is much faster and should be preferred.
		
		 On execution error: does not fail, but updates v:errmsg.
		
		 Note:
		 |keycodes| like [<CR>] are translated, so "<" is special.
		 To input a literal "<", send [<LT>].
		
		 For mouse events use |nvim_input_mouse()|. The pseudokey form
		 `<LeftMouse><col,row>` is deprecated since |api-level| 6.
		
		
		@*param* `keys` — to be typed
		
		@*return* — Number of bytes actually written (can be fewer than
		
		 requested if the buffer becomes full).
	**/
	static function nvim_input(keys:String):Int;

	/**
		 Send mouse event from GUI.
		
		 Non-blocking: does not wait on any result, but queues the event to be
		 processed soon by the event loop.
		
		 Note:
		 Currently this doesn't support "scripting" multiple mouse events
		 by calling it multiple times in a loop: the intermediate mouse
		 positions will be ignored. It should be used to implement real-time
		 mouse input in a GUI. The deprecated pseudokey form
		 (`<LeftMouse><col,row>`) of |nvim_input()| has the same limitation.
		
		
		@*param* `button` — Mouse button: one of "left", "right", "middle", "wheel", "move",
		
		 "x1", "x2".
		
		@*param* `action` — For ordinary buttons, one of "press", "drag", "release".
		
		 For the wheel, one of "up", "down", "left", "right". Ignored for "move".
		
		@*param* `modifier` — String of modifiers each represented by a single char.
		
		 The same specifiers are used as for a key press, except
		 that the "-" separator is optional, so "C-A-", "c-a"
		 and "CA" can all be used to specify Ctrl+Alt+click.
		
		@*param* `grid` — Grid number (used by `ui-multigrid` client), or 0 to let Nvim decide positioning of
		
		 windows. For more information, see [dev-ui-multigrid]
		
		@*param* `row` — Mouse row-position (zero-based, like redraw events)
		
		@*param* `col` — Mouse column-position (zero-based, like redraw events)
	**/
	static function nvim_input_mouse(button:String, action:String, modifier:String, grid:Int, row:Int, col:Int):Dynamic;

	/**
		 Gets the current list of buffers.
		
		 Includes unlisted (unloaded/deleted) buffers, like `:ls!`.
		 Use `nvim_buf_is_loaded()` to check if a buffer is loaded.
		
		@*return* — List of buffer ids
	**/
	static function nvim_list_bufs():lua.Table<Int, Int>;

	/**
		 Get information about all open channels.
		
		@*return* — Array of Dictionaries, each describing a channel with
		
		 the format specified at |nvim_get_chan_info()|.
	**/
	static function nvim_list_chans():lua.Table<Int, lua.Table.AnyTable>;

	/**
		 Gets the paths contained in `runtime-search-path`.
		
		@*return* — List of paths
	**/
	static function nvim_list_runtime_paths():lua.Table<Int, String>;

	/**
		 Gets the current list of `tab-ID`s.
		
		@*return* — List of |tab-ID|s
	**/
	static function nvim_list_tabpages():lua.Table<Int, Int>;

	/**
		 Gets a list of dictionaries representing attached UIs.
		
		 Example: The Nvim builtin `TUI` sets its channel info as described in `startup-tui`. In
		 particular, it sets `client.name` to "nvim-tui". So you can check if the TUI is running by
		 inspecting the client name of each UI:
		
		 ```lua
		 vim.print(vim.api.nvim_get_chan_info(vim.api.nvim_list_uis()[1].chan).client.name)
		 ```
		
		@*return* — Array of UI dictionaries, each with these keys:
		
		 - "height"  Requested height of the UI
		 - "width"   Requested width of the UI
		 - "rgb"     true if the UI uses RGB colors (false implies |cterm-colors|)
		 - "ext_..." Requested UI extensions, see |ui-option|
		 - "chan"    |channel-id| of remote UI
	**/
	static function nvim_list_uis():lua.Table<Int, lua.Table.AnyTable>;

	/**
		 Gets the current list of all `window-ID`s in all tabpages.
		
		@*return* — List of |window-ID|s
	**/
	static function nvim_list_wins():lua.Table<Int, Int>;

	@:native("nvim_load_context")
	private static function __nvim_load_context(dict:lua.Table.AnyTable):Any;

	/**
		 Sets the current editor state from the given `context` map.
		
		@*param* `dict` — `Context` map.
	**/
	inline static function nvim_load_context(dict:lua.Table.AnyTable):Any {
		final dict:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = dict;
		return __nvim_load_context(dict);
	}

	@:native("nvim_notify")
	private static function __nvim_notify(msg:String, log_level:Int, opts:lua.Table.AnyTable):Any;

	@:deprecated
	inline static function nvim_notify(msg:String, log_level:Int, opts:lua.Table.AnyTable):Any {
		final opts:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = opts;
		return __nvim_notify(msg, log_level, opts);
	}

	@:native("nvim_open_tabpage")
	private static function __nvim_open_tabpage(buf:Int, enter:Bool, config:nvim.type.vim.api.keyset.TabpageConfig):Int;

	/**
		 Opens a new tabpage.
		
		@*param* `buf` — Buffer to open in the first window of the new tabpage.
		
		 Use 0 for current buffer.
		
		@*param* `enter` — Enter the tabpage (make it the current tabpage).
		
		@*param* `config` — Configuration for the new tabpage. Keys:
		
		 - after: Position to insert tabpage (default: -1; after current).
		          0 = first, N = after Nth.
		
		@*return* — |tab-ID| of the new tabpage
	**/
	inline static function nvim_open_tabpage(buf:Int, enter:Bool, config:nvim.type.vim.api.keyset.TabpageConfig):Int {
		final config:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.TabpageConfig> = config;
		return __nvim_open_tabpage(buf, enter, config);
	}

	@:native("nvim_open_term")
	private static function __nvim_open_term(buf:Int, opts:nvim.type.vim.api.keyset.OpenTerm):Int;

	/**
		 Open a terminal instance in a buffer
		
		 By default (and currently the only option) the terminal will not be
		 connected to an external process. Instead, input sent on the channel
		 will be echoed directly by the terminal. This is useful to display
		 ANSI terminal sequences returned as part of an RPC message, or similar.
		
		 Note: to directly initiate the terminal using the right size, display the
		 buffer in a configured window before calling this. For instance, for a
		 floating display, first create an empty buffer using `nvim_create_buf()`,
		 then display it using `nvim_open_win()`, and then  call this function.
		 Then `nvim_chan_send()` can be called immediately to process sequences
		 in a virtual terminal having the intended size.
		
		 Example: this `TermHl` command can be used to display and highlight raw ANSI termcodes, so you
		 can use Nvim as a "scrollback pager" (for terminals like kitty): [ansi-colorize](file:///usr/local/share/nvim/runtime/lua/vim/_meta)
		 [terminal-scrollback-pager](file:///usr/local/share/nvim/runtime/lua/vim/_meta)
		
		 ```lua
		 vim.api.nvim_create_user_command('TermHl', function()
		   vim.api.nvim_open_term(0, {})
		 end, { desc = 'Highlights ANSI termcodes in curbuf' })
		 ```
		
		@*param* `buf` — Buffer to use. Buffer contents (if any) will be written
		
		 to the PTY.
		
		@*param* `opts` — Optional parameters.
		
		 - force_crlf: (boolean, default true) Convert "\n" to "\r\n".
		 - on_input: Lua callback for input sent, i e keypresses in terminal
		   mode. Note: keypresses are sent raw as they would be to the pty
		   master end. For instance, a carriage return is sent
		   as a "\r", not as a "\n". `textlock` applies. It is possible
		   to call `nvim_chan_send()` directly in the callback however.
		        `["input", term, bufnr, data]`
		
		@*return* — Channel id, or 0 on error
	**/
	inline static function nvim_open_term(buf:Int, opts:nvim.type.vim.api.keyset.OpenTerm):Int {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.OpenTerm> = opts;
		return __nvim_open_term(buf, opts);
	}

	@:native("nvim_open_win")
	private static function __nvim_open_win(buf:Int, enter:Bool, config:nvim.type.vim.api.keyset.WinConfig):Int;

	/**
		 Opens a new split window, floating window, or external window.
		
		 - Specify `relative` to create a floating window. Floats are drawn over the split layout,
		   relative to a position in some other window. See `api-floatwin`.
		   - Floats must specify `width` and `height`.
		 - Specify `external` to create an external window. External windows are displayed as separate
		   top-level windows managed by the `ui-multigrid` UI (not Nvim).
		 - If `relative` and `external` are omitted, a normal "split" window is created.
		   - The `win` key decides which window to split. If nil or 0, the split will be adjacent to
		     the current window. If -1, a top-level split will be created.
		   - Use `vertical` and `split` to control split direction. For `vertical`, the exact direction
		     is determined by 'splitright' and 'splitbelow'.
		   - Split windows cannot have `bufpos`, `row`, `col`, `border`, `title`, `footer`.
		
		 With relative=editor (row=0,col=0) refers to the top-left corner of the
		 screen-grid and (row=Lines-1,col=Columns-1) refers to the bottom-right
		 corner. Fractional values are allowed, but the builtin implementation
		 (used by non-multigrid UIs) will always round down to nearest integer.
		
		 Out-of-bounds values, and configurations that make the float not fit inside
		 the main editor, are allowed. The builtin implementation truncates values
		 so floats are fully within the main screen grid. External GUIs
		 could let floats hover outside of the main window like a tooltip, but
		 this should not be used to specify arbitrary WM screen positions.
		
		 Examples:
		
		 ```lua
		 -- Window-relative float with 'statusline' enabled:
		 local w1 = vim.api.nvim_open_win(0, false,
		   {relative='win', row=3, col=3, width=40, height=4})
		 vim.wo[w1].statusline = vim.o.statusline
		
		 -- Buffer-relative float (travels as buffer is scrolled):
		 vim.api.nvim_open_win(0, false,
		   {relative='win', width=40, height=4, bufpos={100,10}})
		
		 -- Vertical split left of the current window:
		 vim.api.nvim_open_win(0, false, { split = 'left', win = 0, })
		 ```
		
		@*param* `buf` — Buffer to display, or 0 for current buffer
		
		@*param* `enter` — Enter the window (make it the current window)
		
		@*param* `config` — Map defining the window configuration. Keys:
		
		 - anchor: Decides which corner of the float to place at (row,col):
		    - "NW" northwest (default)
		    - "NE" northeast
		    - "SW" southwest
		    - "SE" southeast
		 - border: (`string|string[]`) (defaults to 'winborder' option) Window border. The string form
		   accepts the same values as the 'winborder' option. The array form must have a length of
		   eight or any divisor of eight, specifying the chars that form the border in a clockwise
		   fashion starting from the top-left corner. For example, the double-box style can be
		   specified as:
		   ```
		   [ "╔", "═" ,"╗", "║", "╝", "═", "╚", "║" ].
		   ```
		   If fewer than eight chars are given, they will be repeated. An ASCII border could be
		   specified as:
		   ```
		   [ "/", "-", \"\\\\\", "|" ],
		   ```
		   Or one char for all sides:
		   ```
		   [ "x" ].
		   ```
		   Empty string can be used to hide a specific border. This example will show only vertical
		   borders, not horizontal:
		   ```
		   [ "", "", "", ">", "", "", "", "<" ]
		   ```
		   By default, `hl-FloatBorder` highlight is used, which links to `hl-WinSeparator` when not
		   defined. Each border side can specify an optional highlight:
		   ```
		   [ ["+", "MyCorner"], ["x", "MyBorder"] ].
		   ```
		 - bufpos: Places float relative to buffer text (only when
		     relative="win"). Takes a tuple of zero-indexed `[line, column]`.
		     `row` and `col` if given are applied relative to this
		     position, else they default to:
		     - `row=1` and `col=0` if `anchor` is "NW" or "NE"
		     - `row=0` and `col=0` if `anchor` is "SW" or "SE"
		       (thus like a tooltip near the buffer text).
		 - col: Column position in units of screen cell width, may be fractional.
		 - external: GUI should display the window as an external
		     top-level window. Currently accepts no other positioning
		     configuration together with this.
		 - fixed: If true when anchor is NW or SW, the float window
		          would be kept fixed even if the window would be truncated.
		 - focusable: Enable focus by user actions (wincmds, mouse events).
		     Defaults to true. Non-focusable windows can be entered by
		     `nvim_set_current_win()`, or, when the `mouse` field is set to true,
		     by mouse events. See `focusable`.
		 - footer: (optional) Footer in window border, string or list.
		     List should consist of `[text, highlight]` tuples.
		     If string, or a tuple lacks a highlight, the default highlight group is `FloatFooter`.
		 - footer_pos: Footer position. Must be set with `footer` option.
		     Value can be one of "left", "center", or "right".
		     Default is `"left"`.
		 - height: Window height (in character cells). Minimum of 1.
		 - hide: If true the floating window will be hidden and the cursor will be invisible when
		         focused on it.
		 - mouse: Specify how this window interacts with mouse events.
		     Defaults to `focusable` value.
		     - If false, mouse events pass through this window.
		     - If true, mouse events interact with this window normally.
		 - noautocmd: Block all autocommands for the duration of the call. Cannot be changed by
		   `nvim_win_set_config()`.
		 - relative: Sets the window layout to "floating", placed at (row,col)
		               coordinates relative to:
		    - "cursor"     Cursor position in current window.
		    - "editor"     The global editor grid.
		    - "laststatus" 'laststatus' if present, or last row.
		    - "mouse"      Mouse position.
		    - "tabline"    Tabline if present, or first row.
		    - "win"        Window given by the `win` field, or current window.
		 - row: Row position in units of "screen cell height", may be fractional.
		 - split: Split direction: "left", "right", "above", "below".
		 - style: (optional) Configure the appearance of the window:
		     - ""         No special style.
		     - "minimal"  Nvim will display the window with many UI options
		                  disabled. This is useful when displaying a temporary
		                  float where the text should not be edited. Disables
		                  'number', 'relativenumber', 'cursorline', 'cursorcolumn',
		                  'foldcolumn', 'spell' and 'list' options. 'signcolumn'
		                  is changed to `auto` and 'colorcolumn' is cleared.
		                  'statuscolumn' is changed to empty. The end-of-buffer
		                   region is hidden by setting `eob` flag of
		                  'fillchars' to a space char, and clearing the
		                  `hl-EndOfBuffer` region in 'winhighlight'.
		 - title: (optional) Title in window border, string or list.
		     List should consist of `[text, highlight]` tuples.
		     If string, or a tuple lacks a highlight, the default highlight group is `FloatTitle`.
		 - title_pos: Title position. Must be set with `title` option.
		     Value can be one of "left", "center", or "right".
		     Default is `"left"`.
		 - vertical: Split vertically `:vertical`.
		 - width: Window width (in character cells). Minimum of 1.
		 - win: `window-ID` target window. Can be in a different tab page. Determines the window to
		     split (negative values act like `:topleft`, `:botright`), the relative window for a
		     `relative="win"` float, or just the target tab page (inferred from the window) for others.
		 - zindex: Stacking order. floats with higher `zindex` go on top on
		             floats with lower indices. Must be larger than zero. The
		             following screen elements have hard-coded z-indices:
		     - 100: insert completion popupmenu
		     - 200: message scrollback
		     - 250: cmdline completion popupmenu (when wildoptions+=pum)
		   The default value for floats are 50.  In general, values below 100 are
		   recommended, unless there is a good reason to overshadow builtin
		   elements.
		 - _cmdline_offset: (EXPERIMENTAL) When provided, anchor the `cmdline-completion`
		   popupmenu to this window, with an offset in screen cell width.
		
		@*return* — |window-ID|, or 0 on error
	**/
	inline static function nvim_open_win(buf:Int, enter:Bool, config:nvim.type.vim.api.keyset.WinConfig):Int {
		final config:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.WinConfig> = config;
		return __nvim_open_win(buf, enter, config);
	}

	@:deprecated
	static function nvim_out_write(str:String):Dynamic;

	@:native("nvim_parse_cmd")
	private static function __nvim_parse_cmd(str:String, opts:nvim.type.vim.api.keyset.Empty):nvim.type.vim.api.keyset.Cmd;

	/**
		 Parse command line.
		
		 Doesn't check the validity of command arguments.
		
		@*param* `str` — Command line string to parse. Cannot contain "\n".
		
		@*param* `opts` — Optional parameters. Reserved for future use.
		
		@*return* — Dict containing command information, with these keys:
		
		 - cmd: (string) Command name.
		 - range: (array) (optional) Command range ([<line1>] [<line2>]).
		                  Omitted if command doesn't accept a range.
		                  Otherwise, has no elements if no range was specified, one element if
		                  only a single range item was specified, or two elements if both range
		                  items were specified.
		 - count: (number) (optional) Command [<count>].
		                   Omitted if command cannot take a count.
		 - reg: (string) (optional) Command [<register>].
		                 Omitted if command cannot take a register.
		 - bang: (boolean) Whether command contains a [<bang>] (!) modifier.
		 - args: (array) Command arguments.
		 - addr: (string) Value of |:command-addr|. Uses short name or "line" for -addr=lines.
		 - nargs: (string) Value of |:command-nargs|.
		 - nextcmd: (string) Next command if there are multiple commands separated by a |:bar|.
		                     Empty if there isn't a next command.
		 - magic: (dict) Which characters have special meaning in the command arguments.
		     - file: (boolean) The command expands filenames. Which means characters such as "%",
		                       "#" and wildcards are expanded.
		     - bar: (boolean) The "|" character is treated as a command separator and the double
		                      quote character (") is treated as the start of a comment.
		 - mods: (dict) |:command-modifiers|.
		     - filter: (dict) |:filter|.
		         - pattern: (string) Filter pattern. Empty string if there is no filter.
		         - force: (boolean) Whether filter is inverted or not.
		     - silent: (boolean) |:silent|.
		     - emsg_silent: (boolean) |:silent!|.
		     - unsilent: (boolean) |:unsilent|.
		     - sandbox: (boolean) |:sandbox|.
		     - noautocmd: (boolean) |:noautocmd|.
		     - browse: (boolean) |:browse|.
		     - confirm: (boolean) |:confirm|.
		     - hide: (boolean) |:hide|.
		     - horizontal: (boolean) |:horizontal|.
		     - keepalt: (boolean) |:keepalt|.
		     - keepjumps: (boolean) |:keepjumps|.
		     - keepmarks: (boolean) |:keepmarks|.
		     - keeppatterns: (boolean) |:keeppatterns|.
		     - lockmarks: (boolean) |:lockmarks|.
		     - noswapfile: (boolean) |:noswapfile|.
		     - tab: (integer) |:tab|. -1 when omitted.
		     - verbose: (integer) |:verbose|. -1 when omitted.
		     - vertical: (boolean) |:vertical|.
		     - split: (string) Split modifier string, is an empty string when there's no split
		                       modifier. If there is a split modifier it can be one of:
		       - "aboveleft": |:aboveleft|.
		       - "belowright": |:belowright|.
		       - "topleft": |:topleft|.
		       - "botright": |:botright|.
	**/
	inline static function nvim_parse_cmd(str:String, opts:nvim.type.vim.api.keyset.Empty):nvim.type.vim.api.keyset.Cmd {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.Empty> = opts;
		return __nvim_parse_cmd(str, opts);
	}

	/**
		 Parse a Vimscript expression.
		
		@*param* `expr` — Expression to parse. Always treated as a single line.
		
		@*param* `flags` — Flags:
		
		 - "E" if EOC tokens are not allowed (determines whether
		   they will stop parsing process or be recognized as an
		   operator/space, though also yielding an error).
		 - "l" when needing to start parsing with lvalues for
		   ":let" or ":for".
		 - "m" if multiple expressions in a row are allowed (only
		   the first one will be parsed),
		 - Common flag sets:
		   - "E" to parse like for `"<C-r>="`.
		   - "lm" to parse for ":let".
		   - "m" to parse like for `":echo"`.
		   - empty string for ":call".
		
		@*param* `hl` — If true, return value will also include "highlight"
		
		 key containing array of 4-tuples (arrays) (Integer,
		 Integer, Integer, String), where first three numbers
		 define the highlighted region and represent line,
		 starting column and ending column (latter exclusive:
		 one should highlight region [start_col, end_col)).
		
		@*return* — 
		
		 - AST: top-level dict with these keys:
		   - "error": Dict with error, present only if parser saw some
		            error. Contains the following keys:
		     - "message": String, error message in printf format, translated.
		                  Must contain exactly one `%.*s`.
		     - "arg": String, error message argument.
		   - "len": Amount of bytes successfully parsed. With flags equal to ""
		            that should be equal to the length of expr string.
		            ("Successfully parsed" here means "participated in AST
		             creation", not "till the first error".)
		   - "ast": AST, either nil or a dict with these keys:
		     - "type": node type, one of the value names from ExprASTNodeType
		               stringified without "kExprNode" prefix.
		     - "start": a pair `[line, column]` describing where node is "started"
		                where "line" is always 0 (will not be 0 if you will be
		                using this API on e.g. ":let", but that is not
		                present yet). Both elements are Integers.
		     - "len": “length” of the node. This and "start" are there for
		              debugging purposes primary (debugging parser and providing
		              debug information).
		     - "children": a list of nodes described in top/"ast". There always
		                   is zero, one or two children, key will not be present
		                   if node has no children. Maximum number of children
		                   may be found in node_maxchildren array.
		 - Local values (present only for certain nodes):
		   - "scope": a single Integer, specifies scope for "Option" and
		              "PlainIdentifier" nodes. For "Option" it is one of
		              ExprOptScope values, for "PlainIdentifier" it is one of
		              ExprVarScope values.
		   - "ident": identifier (without scope, if any), present for "Option",
		              "PlainIdentifier", "PlainKey" and "Environment" nodes.
		   - "name": Integer, register name (one character) or -1. Only present
		           for "Register" nodes.
		   - "cmp_type": String, comparison type, one of the value names from
		                 ExprComparisonType, stringified without "kExprCmp"
		                 prefix. Only present for "Comparison" nodes.
		   - "ccs_strategy": String, case comparison strategy, one of the
		                     value names from ExprCaseCompareStrategy,
		                     stringified without "kCCStrategy" prefix. Only
		                     present for "Comparison" nodes.
		   - "augmentation": String, augmentation type for "Assignment" nodes.
		                     Is either an empty string, "Add", "Subtract" or
		                     "Concat" for "=", "+=", "-=" or ".=" respectively.
		   - "invert": Boolean, true if result of comparison needs to be
		               inverted. Only present for "Comparison" nodes.
		   - "ivalue": Integer, integer value for "Integer" nodes.
		   - "fvalue": Float, floating-point value for "Float" nodes.
		   - "svalue": String, value for "SingleQuotedString" and
		               "DoubleQuotedString" nodes.
	**/
	static function nvim_parse_expression(expr:String, flags:String, hl:Bool):lua.Table.AnyTable;

	/**
		 Pastes at cursor (in any mode), and sets "redo" so dot (`.`) will repeat the input. UIs call
		 this to implement "paste", but it's also intended for use by scripts to input large,
		 dot-repeatable blocks of text (as opposed to `nvim_input()` which is subject to mappings/events
		 and is thus much slower).
		
		 Invokes the `vim.paste()` handler, which handles each mode appropriately.
		
		 Errors ('nomodifiable', `vim.paste()` failure, …) are reflected in `err` but do not affect the
		 return value (which is strictly decided by `vim.paste()`).  On error or cancel, subsequent calls
		 are ignored ("drained") until the next paste is initiated (phase 1 or -1).
		
		 Useful in mappings and scripts to insert multiline text. Example:
		
		 ```lua
		 vim.keymap.set('n', 'x', function()
		   vim.api.nvim_paste([[
		     line1
		     line2
		     line3
		   ]], false, -1)
		 end, { buf = 0 })
		 ```
		
		@*param* `data` — Multiline input. Lines break at LF ("\n"). May be binary (containing NUL bytes).
		
		@*param* `crlf` — Also break lines at CR and CRLF.
		
		@*param* `phase` — -1: paste in a single call (i.e. without streaming).
		
		 To "stream" a paste, call `nvim_paste` sequentially with
		 these `phase` values:
		   - 1: starts the paste (exactly once)
		   - 2: continues the paste (zero or more times)
		   - 3: ends the paste (exactly once)
		
		@*return* — 
		
		 - true: Client may continue pasting.
		 - false: Client should cancel the paste.
	**/
	static function nvim_paste(data:String, crlf:Bool, phase:Int):Bool;

	@:native("nvim_put")
	private static function __nvim_put(lines:lua.Table<Int, String>, type:String, after:Bool, follow:Bool):Dynamic;

	/**
		 Puts text at cursor, in any mode. For dot-repeatable input, use `nvim_paste()`.
		
		 Compare `:put` and `p` which are always linewise.
		
		@*param* `lines` — `readfile()`-style list of lines. `channel-lines`
		
		@*param* `type` — Edit behavior: any `getregtype()` result, or:
		
		 - "b" `blockwise-visual` mode (may include width, e.g. "b3")
		 - "c" `charwise` mode
		 - "l" `linewise` mode
		 - ""  guess by contents, see `setreg()`
		
		@*param* `after` — If true insert after cursor (like `p`), or before (like `P`).
		
		@*param* `follow` — If true place cursor at end of inserted text.
	**/
	inline static function nvim_put(lines:Array<String>, type:String, after:Bool, follow:Bool):Dynamic {
		final lines:nvim.helper.Native.LuaArray<String> = lines;
		return __nvim_put(lines, type, after, follow);
	}

	/**
		 Replaces terminal codes and `keycodes` ([<CR>], [<Esc>], ...) in a string with
		 the internal representation.
		
		
		 Note:
		 Lua can use |vim.keycode()| instead.
		
		@*param* `str` — String to be converted.
		
		@*param* `from_part` — Legacy Vim parameter. Usually true.
		
		@*param* `do_lt` — Also translate [<lt>]. Ignored if `special` is false.
		
		@*param* `special` — Replace `keycodes`, e.g. [<CR>] becomes a "\r" char.
		
		See:
		  * ~replace_termcodes~
		  * ~cpoptions~
	**/
	static function nvim_replace_termcodes(str:String, from_part:Bool, do_lt:Bool, special:Bool):String;

	@:native("nvim_select_popupmenu_item")
	private static function __nvim_select_popupmenu_item(item:Int, insert:Bool, finish:Bool, opts:nvim.type.vim.api.keyset.Empty):Dynamic;

	/**
		 Selects an item in the completion popup menu.
		
		 If neither `ins-completion` nor `cmdline-completion` popup menu is active
		 this API call is silently ignored.
		 Useful for an external UI using `ui-popupmenu` to control the popup menu with the mouse.
		 Can also be used in a mapping; use [<Cmd>] `:map-cmd` or a Lua mapping to ensure the mapping
		 doesn't end completion mode.
		
		@*param* `item` — Index (zero-based) of the item to select. Value of -1 selects nothing
		
		 and restores the original text.
		
		@*param* `insert` — For `ins-completion`, whether the selection should be inserted in the buffer.
		
		 Ignored for `cmdline-completion`.
		
		@*param* `finish` — Finish the completion and dismiss the popup menu. Implies {insert}.
		
		@*param* `opts` — Optional parameters. Reserved for future use.
	**/
	inline static function nvim_select_popupmenu_item(item:Int, insert:Bool, finish:Bool, opts:nvim.type.vim.api.keyset.Empty):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.Empty> = opts;
		return __nvim_select_popupmenu_item(item, insert, finish, opts);
	}

	/**
		 Sets the current window's buffer to `buf`.
		
		@*param* `buf` — Buffer id
	**/
	static function nvim_set_current_buf(buf:Int):Dynamic;

	/**
		 Changes the global working directory.
		
		@*param* `dir` — Directory path
	**/
	static function nvim_set_current_dir(dir:String):Dynamic;

	/**
		 Sets the text on the current line.
		
		@*param* `line` — Line contents
	**/
	static function nvim_set_current_line(line:String):Dynamic;

	/**
		 Sets the current tabpage.
		
		@*param* `tabpage` — `tab-ID` to focus
	**/
	static function nvim_set_current_tabpage(tabpage:Int):Dynamic;

	/**
		 Navigates to the given window (and tabpage, implicitly).
		
		@*param* `win` — `window-ID` to focus
	**/
	static function nvim_set_current_win(win:Int):Dynamic;

	@:native("nvim_set_decoration_provider")
	private static function __nvim_set_decoration_provider(ns_id:Int, opts:nvim.type.vim.api.keyset.SetDecorationProvider):Dynamic;

	/**
		 Set or change decoration provider for a `namespace`
		
		 This is a very general purpose interface for having Lua callbacks
		 being triggered during the redraw code.
		
		 The expected usage is to set `extmarks` for the currently
		 redrawn buffer. `nvim_buf_set_extmark()` can be called to add marks
		 on a per-window or per-lines basis. Use the `ephemeral` key to only
		 use the mark for the current screen redraw (the callback will be called
		 again for the next redraw).
		
		 Note: this function should not be called often. Rather, the callbacks
		 themselves can be used to throttle unneeded callbacks. the `on_start`
		 callback can return `false` to disable the provider until the next redraw.
		 Similarly, return `false` in `on_win` will skip the `on_line` and `on_range` calls
		 for that window (but any extmarks set in `on_win` will still be used).
		 A plugin managing multiple sources of decoration should ideally only set
		 one provider, and merge the sources internally. You can use multiple `ns_id`
		 for the extmarks set/modified inside the callback anyway.
		
		 Note: doing anything other than setting extmarks is considered experimental.
		 Doing things like changing options are not explicitly forbidden, but is
		 likely to have unexpected consequences (such as 100% CPU consumption).
		 Doing `vim.rpcnotify` should be OK, but `vim.rpcrequest` is quite dubious
		 for the moment.
		
		 Note: It is not allowed to remove or update extmarks in `on_line` or `on_range` callbacks.
		
		@*param* `ns_id` — Namespace id from `nvim_create_namespace()`
		
		@*param* `opts` — Table of callbacks:
		
		 - on_buf: called for each buffer being redrawn (once per edit,
		   before window callbacks)
		   ```
		     ["buf", bufnr, tick]
		   ```
		 - on_end: called at the end of a redraw cycle
		   ```
		     ["end", tick]
		   ```
		 - on_line: (deprecated, use on_range instead)
		   ```
		     ["line", winid, bufnr, row]
		   ```
		 - on_range: called for each buffer range being redrawn.
		   Range is end-exclusive and may span multiple lines. Range
		   bounds point to the first byte of a character. An end position
		   of the form (lnum, 0), including (number of lines, 0), is valid
		   and indicates that EOL of the preceding line is included.
		   ```
		     ["range", winid, bufnr, begin_row, begin_col, end_row, end_col]
		   ```
		
		   In addition to returning a boolean, it is also allowed to
		   return a `skip_row, skip_col` pair of integers. This implies
		   that this function does not need to be called until a range
		   which continues beyond the skipped position. A single integer
		   return value `skip_row` is short for `skip_row, 0`
		
		 - on_start: called first on each screen redraw
		   ```
		     ["start", tick]
		   ```
		 - on_win: called when starting to redraw a specific window.
		   ```
		     ["win", winid, bufnr, toprow, botrow]
		   ```
	**/
	inline static function nvim_set_decoration_provider(ns_id:Int, opts:nvim.type.vim.api.keyset.SetDecorationProvider):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.SetDecorationProvider> = opts;
		return __nvim_set_decoration_provider(ns_id, opts);
	}

	@:native("nvim_set_hl")
	private static function __nvim_set_hl(ns_id:Int, name:String, val:nvim.type.vim.api.keyset.Highlight):Dynamic;

	/**
		 Sets a highlight group. By default, replaces the entire definition (e.g. `nvim_set_hl(0, 'Visual', {})`
		 will clear the "Visual" group), unless `update` is specified.
		
		 Note:
		 The fg and bg keys also accept the string values `"fg"` or `"bg"`
		 which act as aliases to the corresponding foreground and background
		 values of the Normal group. If the Normal group has not been defined,
		 using these values results in an error.
		
		 If `link` is used in combination with other attributes; only the
		 `link` will take effect (see |:hi-link|).
		
		
		@*param* `ns_id` — Namespace id for this highlight `nvim_create_namespace()`.
		
		 Use 0 to set a highlight group globally `:highlight`.
		 Highlights from non-global namespaces are not active by default, use
		 `nvim_set_hl_ns()` or `nvim_win_set_hl_ns()` to activate them.
		
		@*param* `name` — Highlight group name, e.g. "ErrorMsg"
		
		@*param* `val` — Highlight definition map, accepts the following keys:
		
		 - altfont: boolean
		 - bg: color name or "#RRGGBB", see note.
		 - bg_indexed: boolean. If true, `bg` is an RGB approximation of `ctermbg`
		   (a palette index). UIs rendering cterm natively may prefer `ctermbg`.
		 - blend: integer between 0 and 100
		 - blink: boolean
		 - bold: boolean
		 - conceal: boolean Concealment at the UI level (terminal SGR), unrelated to `:syn-conceal`.
		 - cterm: cterm attribute map, like `highlight-args`. If not set, cterm attributes
		   will match those from the attribute map documented above.
		 - ctermbg: Sets background of cterm color `ctermbg`
		 - ctermfg: Sets foreground of cterm color `ctermfg`
		 - default: boolean Don't override existing definition `:hi-default`
		 - dim: boolean
		 - fg: Color name or "#RRGGBB", see note.
		 - fg_indexed: boolean. Same as `bg_indexed`, for `fg` and `ctermfg`.
		 - force: boolean (default false) Update the highlight group even if it already exists.
		 - italic: boolean
		 - link: Name of highlight group to link to. `:hi-link`
		 - link_global: Like "link", but always resolved in the global namespace (ns=0).
		 - nocombine: boolean
		 - overline: boolean
		 - reverse: boolean
		 - sp: Color name or "#RRGGBB"
		 - standout: boolean
		 - strikethrough: boolean
		 - undercurl: boolean
		 - underdashed: boolean
		 - underdotted: boolean
		 - underdouble: boolean
		 - underline: boolean
		 - update: boolean (default false) Update specified attributes only, leave others unchanged.
	**/
	inline static function nvim_set_hl(ns_id:Int, name:String, val:nvim.type.vim.api.keyset.Highlight):Dynamic {
		final val:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.Highlight> = val;
		return __nvim_set_hl(ns_id, name, val);
	}

	/**
		 Set active namespace for highlights defined with `nvim_set_hl()`. This can be set for
		 a single window, see `nvim_win_set_hl_ns()`.
		
		@*param* `ns_id` — the namespace to use
	**/
	static function nvim_set_hl_ns(ns_id:Int):Dynamic;

	/**
		 Set active namespace for highlights defined with `nvim_set_hl()` while redrawing.
		
		 This function is meant to be called while redrawing, primarily from
		 `nvim_set_decoration_provider()` on_win and on_line callbacks, which
		 are allowed to change the namespace during a redraw cycle.
		
		@*param* `ns_id` — the namespace to activate
	**/
	static function nvim_set_hl_ns_fast(ns_id:Int):Dynamic;

	@:native("nvim_set_keymap")
	private static function __nvim_set_keymap(mode:String, lhs:String, rhs:String, opts:nvim.type.vim.api.keyset.Keymap):Dynamic;

	/**
		 Sets a global `mapping` for the given mode.
		
		 To set a buffer-local mapping, use `nvim_buf_set_keymap()`.
		
		 Unlike `:map`, leading/trailing whitespace is accepted as part of the {lhs} or {rhs}.
		 Empty {rhs} is [<Nop>]. `keycodes` are replaced as usual.
		
		 Example:
		
		 ```vim
		 call nvim_set_keymap('n', ' <NL>', '', {'nowait': v:true})
		 ```
		
		 is equivalent to:
		
		 ```vim
		 nmap <nowait> <Space><NL> <Nop>
		 ```
		
		@*param* `mode` — Mode short-name (map command prefix: "n", "i", "v", "x", …)
		
		 or "!" for `:map!`, or empty string for `:map`.
		 "ia", "ca" or "!a" for abbreviation in Insert mode, Cmdline mode, or both, respectively
		
		@*param* `lhs` — Left-hand-side `{lhs}` of the mapping.
		
		@*param* `rhs` — Right-hand-side `{rhs}` of the mapping.
		
		@*param* `opts` — Optional parameters map: Accepts all `:map-arguments` as keys except [<buffer>],
		
		 values are booleans (default false). Also:
		 - "callback" Lua function called in place of {rhs}.
		 - "desc" human-readable description.
		 - "noremap" disables `recursive_mapping`, like `:noremap`
		 - "replace_keycodes" (boolean) When "expr" is true, replace keycodes in the
		   resulting string (see `nvim_replace_termcodes()`). Returning nil from the Lua
		   "callback" is equivalent to returning an empty string.
	**/
	inline static function nvim_set_keymap(mode:String, lhs:String, rhs:String, opts:nvim.type.vim.api.keyset.Keymap):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.Keymap> = opts;
		return __nvim_set_keymap(mode, lhs, rhs, opts);
	}

	@:deprecated
	static function nvim_set_option(name:String, value:Any):Dynamic;

	@:native("nvim_set_option_value")
	private static function __nvim_set_option_value(name:String, value:Any, opts:nvim.type.vim.api.keyset.Option):Dynamic;

	/**
		 Sets the value of an option. The behavior of this function matches that of
		 `:set`: for global-local options, both the global and local value are set
		 unless otherwise specified with {scope}.
		
		 Note the options {win} and {buf} cannot be used together.
		
		@*param* `name` — Option name
		
		@*param* `value` — New option value
		
		@*param* `opts` — Optional parameters
		
		 - buf: Buffer number. Used for setting buffer local option.
		 - scope: One of "global" or "local". Analogous to
		 `:setglobal` and `:setlocal`, respectively.
		 - win: `window-ID`. Used for setting window local option.
	**/
	inline static function nvim_set_option_value(name:String, value:Any, opts:nvim.type.vim.api.keyset.Option):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.Option> = opts;
		return __nvim_set_option_value(name, value, opts);
	}

	/**
		 Sets a global (g:) variable.
		
		@*param* `name` — Variable name
		
		@*param* `value` — Variable value
	**/
	static function nvim_set_var(name:String, value:Any):Dynamic;

	/**
		 Sets a v: variable, if it is not readonly.
		
		@*param* `name` — Variable name
		
		@*param* `value` — Variable value
	**/
	static function nvim_set_vvar(name:String, value:Any):Dynamic;

	/**
		 Calculates the number of display cells occupied by `text`.
		 Control characters including [<Tab>] count as one cell.
		
		@*param* `text` — Some text
		
		@*return* — Number of cells
	**/
	static function nvim_strwidth(text:String):Int;

	/**
		 Removes a tab-scoped (t:) variable
		
		@*param* `tabpage` — `tab-ID`, or 0 for current tabpage
		
		@*param* `name` — Variable name
	**/
	static function nvim_tabpage_del_var(tabpage:Int, name:String):Dynamic;

	/**
		 Gets the tabpage number
		
		@*param* `tabpage` — `tab-ID`, or 0 for current tabpage
		
		@*return* — Tabpage number
	**/
	static function nvim_tabpage_get_number(tabpage:Int):Int;

	/**
		 Gets a tab-scoped (t:) variable
		
		@*param* `tabpage` — `tab-ID`, or 0 for current tabpage
		
		@*param* `name` — Variable name
		
		@*return* — Variable value
	**/
	static function nvim_tabpage_get_var(tabpage:Int, name:String):Any;

	/**
		 Gets the current window in a tabpage
		
		@*param* `tabpage` — `tab-ID`, or 0 for current tabpage
		
		@*return* — |window-ID|
	**/
	static function nvim_tabpage_get_win(tabpage:Int):Int;

	/**
		 Checks if a tabpage is valid
		
		@*param* `tabpage` — `tab-ID`, or 0 for current tabpage
		
		@*return* — true if the tabpage is valid, false otherwise
	**/
	static function nvim_tabpage_is_valid(tabpage:Int):Bool;

	/**
		 Gets the windows in a tabpage
		
		@*param* `tabpage` — `tab-ID`, or 0 for current tabpage
		
		@*return* — List of windows in `tabpage`
	**/
	static function nvim_tabpage_list_wins(tabpage:Int):lua.Table<Int, Int>;

	/**
		 Sets a tab-scoped (t:) variable
		
		@*param* `tabpage` — `tab-ID`, or 0 for current tabpage
		
		@*param* `name` — Variable name
		
		@*param* `value` — Variable value
	**/
	static function nvim_tabpage_set_var(tabpage:Int, name:String, value:Any):Dynamic;

	/**
		 Sets the current window in a tabpage
		
		@*param* `tabpage` — `tab-ID`, or 0 for current tabpage
		
		@*param* `win` — `window-ID`, must already belong to {tabpage}
	**/
	static function nvim_tabpage_set_win(tabpage:Int, win:Int):Dynamic;

	/**
		 Sends arbitrary data to a UI. Use this instead of `nvim_chan_send()` or `io.stdout:write()`, if
		 you really want to write to the `TUI` host terminal.
		
		 Emits a "ui_send" event to all UIs with the "stdout_tty" `ui-option` set. UIs are expected to
		 write the received data to a connected TTY if one exists.
		
		@*param* `content` — Content to write to the TTY
	**/
	static function nvim_ui_send(content:String):Dynamic;

	/**
		 Calls a function with window as temporary current window.
		
		
		 @see `:help win_execute()`
		
		@*param* `win` — `window-ID`, or 0 for current window
		
		@*param* `fun` — Function to call inside the window (currently Lua callable
		
		 only)
		
		@*return* — Return value of function.
		
		See: [vim.api.nvim_buf_call](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#278#9)
	**/
	static function nvim_win_call(win:Int, fun:haxe.Constraints.Function):Any;

	/**
		 Closes the window (like `:close` with a `window-ID`).
		
		@*param* `win` — `window-ID`, or 0 for current window
		
		@*param* `force` — Behave like `:close!` The last window of a buffer with
		
		 unwritten changes can be closed. The buffer will become
		 hidden, even if 'hidden' is not set.
	**/
	static function nvim_win_close(win:Int, force:Bool):Dynamic;

	/**
		 Removes a window-scoped (w:) variable
		
		@*param* `win` — `window-ID`, or 0 for current window
		
		@*param* `name` — Variable name
	**/
	static function nvim_win_del_var(win:Int, name:String):Dynamic;

	/**
		 Gets the current buffer in a window
		
		@*param* `win` — `window-ID`, or 0 for current window
		
		@*return* — Buffer id
	**/
	static function nvim_win_get_buf(win:Int):Int;

	/**
		 Gets window configuration in the form of a dict which can be passed as the `config` parameter of
		 `nvim_open_win()`.
		
		 For non-floating windows, `relative` is empty.
		
		@*param* `win` — `window-ID`, or 0 for current window
		
		@*return* — Map defining the window configuration, see |nvim_open_win()|
	**/
	static function nvim_win_get_config(win:Int):nvim.type.vim.api.keyset.WinConfigRet;

	/**
		 Gets the (1,0)-indexed, buffer-relative cursor position for a given window
		 (different windows showing the same buffer have independent cursor
		 positions). `api-indexing`
		
		
		 @see `:help getcurpos()`
		
		@*param* `win` — `window-ID`, or 0 for current window
		
		@*return* — (row, col) tuple
	**/
	static function nvim_win_get_cursor(win:Int):{ var 1 : Int; var 2 : Int; };

	/**
		 Gets the window height
		
		@*param* `win` — `window-ID`, or 0 for current window
		
		@*return* — Height as a count of rows
	**/
	static function nvim_win_get_height(win:Int):Int;

	/**
		 Gets the window number
		
		@*param* `win` — `window-ID`, or 0 for current window
		
		@*return* — Window number
	**/
	static function nvim_win_get_number(win:Int):Int;

	@:deprecated
	static function nvim_win_get_option(window:Int, name:String):Any;

	/**
		 Gets the window position in display cells. First position is zero.
		
		@*param* `win` — `window-ID`, or 0 for current window
		
		@*return* — (row, col) tuple with the window position
	**/
	static function nvim_win_get_position(win:Int):{ var 1 : Int; var 2 : Int; };

	/**
		 Gets the window tabpage
		
		@*param* `win` — `window-ID`, or 0 for current window
		
		@*return* — Tabpage that contains the window
	**/
	static function nvim_win_get_tabpage(win:Int):Int;

	/**
		 Gets a window-scoped (w:) variable
		
		@*param* `win` — `window-ID`, or 0 for current window
		
		@*param* `name` — Variable name
		
		@*return* — Variable value
	**/
	static function nvim_win_get_var(win:Int, name:String):Any;

	/**
		 Gets the window width
		
		@*param* `win` — `window-ID`, or 0 for current window
		
		@*return* — Width as a count of columns
	**/
	static function nvim_win_get_width(win:Int):Int;

	/**
		 Closes the window and hide the buffer it contains (like `:hide` with a
		 `window-ID`).
		
		 Like `:hide` the buffer becomes hidden unless another window is editing it,
		 or 'bufhidden' is `unload`, `delete` or `wipe` as opposed to `:close` or
		 `nvim_win_close()`, which will close the buffer.
		
		@*param* `win` — `window-ID`, or 0 for current window
	**/
	static function nvim_win_hide(win:Int):Dynamic;

	/**
		 Checks if a window is valid
		
		@*param* `win` — `window-ID`, or 0 for current window
		
		@*return* — true if the window is valid, false otherwise
	**/
	static function nvim_win_is_valid(win:Int):Bool;

	/**
		 Sets the current buffer in a window.
		
		 Note: As a side-effect, this executes `BufEnter` and `BufLeave` autocommands.
		
		@*param* `win` — `window-ID`, or 0 for current window
		
		@*param* `buf` — Buffer id
	**/
	static function nvim_win_set_buf(win:Int, buf:Int):Dynamic;

	@:native("nvim_win_set_config")
	private static function __nvim_win_set_config(win:Int, config:nvim.type.vim.api.keyset.WinConfig):Dynamic;

	/**
		 Reconfigures the layout and properties of a window.
		
		 - Updates only the given keys; unspecified (`nil`) keys will not be changed.
		 - Can move a window to another tabpage.
		 - Can transform a window to/from a float.
		 - Keys `row` / `col` / `relative` must be specified together.
		 - Cannot move the last window in a tabpage to a different one.
		
		 Example: to convert a floating window to a "normal" split window, specify the `win` field:
		
		 ```lua
		 vim.api.nvim_win_set_config(0, { split = 'above', win = vim.fn.win_getid(1), })
		 ```
		
		
		@*param* `win` — `window-ID`, or 0 for current window
		
		@*param* `config` — Map defining the window configuration, see [nvim_open_win()]
		
		See: [vim.api.nvim_open_win](file:///usr/local/share/nvim/runtime/lua/vim/_meta/api.gen.lua#1896#9)
	**/
	inline static function nvim_win_set_config(win:Int, config:nvim.type.vim.api.keyset.WinConfig):Dynamic {
		final config:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.WinConfig> = config;
		return __nvim_win_set_config(win, config);
	}

	@:native("nvim_win_set_cursor")
	private static function __nvim_win_set_cursor(win:Int, pos:{ var 1 : Int; var 2 : Int; }):Dynamic;

	/**
		 Sets the (1,0)-indexed cursor position (byte offset) in the window. `api-indexing`
		 This scrolls the window even if it is not the current one.
		
		@*param* `win` — `window-ID`, or 0 for current window
		
		@*param* `pos` — (row, col) tuple representing the new position
	**/
	inline static function nvim_win_set_cursor(win:Int, pos:{ var 1 : Int; var 2 : Int; }):Dynamic {
		final pos:nvim.helper.Native.LuaObject<{ var 1 : Int; var 2 : Int; }> = pos;
		return __nvim_win_set_cursor(win, pos);
	}

	/**
		 Sets the window height.
		
		@*param* `win` — `window-ID`, or 0 for current window
		
		@*param* `height` — Height as a count of rows
	**/
	static function nvim_win_set_height(win:Int, height:Int):Dynamic;

	/**
		 Set highlight namespace for a window. This will use highlights defined with
		 `nvim_set_hl()` for this namespace, but fall back to global highlights (ns=0) when
		 missing.
		
		 This takes precedence over the 'winhighlight' option.
		
		@*param* `ns_id` — the namespace to use
	**/
	static function nvim_win_set_hl_ns(win:Int, ns_id:Int):Dynamic;

	@:deprecated
	static function nvim_win_set_option(window:Int, name:String, value:Any):Dynamic;

	/**
		 Sets a window-scoped (w:) variable
		
		@*param* `win` — `window-ID`, or 0 for current window
		
		@*param* `name` — Variable name
		
		@*param* `value` — Variable value
	**/
	static function nvim_win_set_var(win:Int, name:String, value:Any):Dynamic;

	/**
		 Sets the window width. This will only succeed if the screen is split
		 vertically.
		
		@*param* `win` — `window-ID`, or 0 for current window
		
		@*param* `width` — Width as a count of columns
	**/
	static function nvim_win_set_width(win:Int, width:Int):Dynamic;

	@:native("nvim_win_text_height")
	private static function __nvim_win_text_height(win:Int, opts:nvim.type.vim.api.keyset.WinTextHeight):nvim.type.vim.api.keyset.WinTextHeightRet;

	/**
		 Computes the number of screen lines occupied by a range of text in a given window.
		 Works for off-screen text and takes folds into account.
		
		 Diff filler or virtual lines above a line are counted as a part of that line,
		 unless the line is on "start_row" and "start_vcol" is specified.
		
		 Diff filler or virtual lines below the last buffer line are counted in the result
		 when "end_row" is omitted.
		
		 Line indexing is similar to `nvim_buf_get_text()`.
		
		 @see `:help virtcol()` for text width.
		
		@*param* `win` — `window-ID`, or 0 for current window.
		
		@*param* `opts` — Optional parameters:
		
		 - end_row: Ending line index, 0-based inclusive.
		            When omitted end at the very bottom.
		 - end_vcol: Ending virtual column index on "end_row",
		             0-based exclusive, rounded up to full screen lines.
		             When 0 only include diff filler and virtual lines above
		             "end_row". When omitted include the whole line.
		 - max_height: Don't add the height of lines below the row
		               for which this height is reached. Useful to e.g. limit the
		               height to the window height, avoiding unnecessary work. Or
		               to find out how many buffer lines beyond "start_row" take
		               up a certain number of logical lines (returned in
		               "end_row" and "end_vcol").
		 - start_row: Starting line index, 0-based inclusive.
		              When omitted start at the very top.
		 - start_vcol: Starting virtual column index on "start_row",
		               0-based inclusive, rounded down to full screen lines.
		               When omitted include the whole line.
		
		@*return* — Dict containing text height information, with these keys:
		
		 - all: The total number of screen lines occupied by the range.
		 - fill: The number of diff filler or virtual lines among them.
		 - end_row: The row on which the returned height is reached (first row of
		   a closed fold).
		 - end_vcol: Ending virtual column in "end_row" where "max_height" or the returned
		   height is reached. 0 if "end_row" is a closed fold.
	**/
	inline static function nvim_win_text_height(win:Int, opts:nvim.type.vim.api.keyset.WinTextHeight):nvim.type.vim.api.keyset.WinTextHeightRet {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.api.keyset.WinTextHeight> = opts;
		return __nvim_win_text_height(win, opts);
	}

}