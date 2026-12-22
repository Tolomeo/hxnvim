package nvim.vim;

@:native("vim.ui") extern class Ui {
	@:native("_get_open_cmd")
	private static function ___get_open_cmd():nvim.helper.Multireturn<Null<lua.Table<Int, String>>, Null<String>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Get an available command used to open the path or URL.
		
		@*return* — Command, or nil if not found.
		
		@*return* — Error message on failure, or nil on success.
	**/
	inline static function _get_open_cmd():nvim.helper.Multireturn.Return2<Null<lua.Table<Int, String>>, Null<String>> {
		return ___get_open_cmd();
	}

	/**
		 Returns all URLs at cursor, if any.
	**/
	static function _get_urls():lua.Table<Int, String>;

	@:native("input")
	private static function __input(?opts:nvim.type.vim.ui.input.Opts, on_confirm:(?input:String) -> Dynamic):Dynamic;

	/**
		 Prompts the user for input, allowing arbitrary (potentially asynchronous) work until
		 `on_confirm`.
		
		 Example:
		
		 ```lua
		 local opts = { prompt = 'Enter value for shiftwidth: ', scope = 'buffer' }
		 vim.ui.input(opts, function(input)
		     vim.o.shiftwidth = tonumber(input)
		 end)
		 ```
		
		@*param* `opts` — Additional options. See |input()|
		
		               `input` is what the user typed (it might be
		               an empty string if nothing was entered), or
		               `nil` if the user aborted the dialog.
	**/
	inline static function input(?opts:nvim.type.vim.ui.input.Opts, on_confirm:(?input:String) -> Dynamic):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.ui.input.Opts> = opts;
		return __input(opts, on_confirm);
	}

	@:native("open")
	private static function __open(path:String, ?opt:nvim.type.vim.ui.open.Opts):nvim.helper.Multireturn<Null<nvim.type.vim.SystemObj>, Null<String>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Opens `path` with the system default handler (macOS `open`, Windows `explorer.exe`, Linux
		 `xdg-open`, …), or returns (but does not show) an error message on failure.
		
		 Can also be invoked with `:Open`. [:Open](file:///usr/local/share/nvim/runtime/lua/vim)
		
		 Expands "~/" and environment variables in filesystem paths.
		
		 Examples:
		
		 ```lua
		 -- Asynchronous.
		 vim.ui.open("https://neovim.io/")
		 vim.ui.open("~/path/to/file")
		 -- Use the "osurl" command to handle the path or URL.
		 vim.ui.open("gh#neovim/neovim!29490", { cmd = { 'osurl' } })
		 -- Synchronous (wait until the process exits).
		 local cmd, err = vim.ui.open("$VIMRUNTIME")
		 if cmd then
		   cmd:wait()
		 end
		 ```
		
		@*param* `path` — Path or URL to open
		
		@*param* `opt` — Options
		
		
		@*return* — Command object, or nil if not found.
		
		@*return* — Error message on failure, or nil on success.
	**/
	inline static function open(path:String, ?opt:nvim.type.vim.ui.open.Opts):nvim.helper.Multireturn.Return2<Null<nvim.type.vim.SystemObj>, Null<String>> {
		final opt:nvim.helper.Native.LuaObject<nvim.type.vim.ui.open.Opts> = opt;
		return __open(path, opt);
	}

	/**
		 Gets a status description summarizing currently running progress messages.
		 Convenient for inclusion in 'statusline'.
		
		@*return* — Progress status
	**/
	static function progress_status():String;

	@:native("select")
	private static function __select<T>(items:lua.Table<Int, T>, opts:nvim.type.vim.ui.select.Opts, on_choice:(?item:Null<T>, ?idx:Null<Int>) -> Dynamic):Dynamic;

	/**
		 Prompts the user to pick from a list of items, allowing arbitrary (potentially asynchronous)
		 work until `on_choice`.
		
		 Plugins may override `vim.ui.select` to provide a custom "picker" interface; they are expected
		 to call the `format_item` and `preview_item` handlers (if any) provided by the caller. They may
		 also use the `kind` hint (if provided by the caller) to decide how to handle some items.
		
		 Note: the default `vim.ui.select` currently doesn't support preview.
		
		 Example:
		
		 ```lua
		 vim.ui.select({ 'tabs', 'spaces' }, {
		   prompt = 'Select tabs or spaces:',
		   format_item = function(item)
		     return ('I choose %s!'):format(item)
		   end,
		   preview_item = function(item)
		     local lines = { 'This is ' .. vim.inspect(item) }
		     local buf = vim.api.nvim_create_buf(false, true)
		     vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
		     vim.bo[buf].bufhidden = 'wipe'
		     return { buf = buf }
		   end,
		 }, function(choice)
		   vim.o.expandtab = choice == 'spaces'
		   vim.print(('Selected "%s" => expandtab=%s'):format(choice, vim.o.expandtab))
		 end)
		 ```
		
		@*param* `items` — Arbitrary items
		
		@*param* `opts` — Options
		
		@*param* `on_choice` — Called once the user made a choice.
		
		 `idx` is the 1-based index of `item` within `items`, or `nil` if the user aborted the dialog.
	**/
	inline static function select<T>(items:Array<T>, opts:nvim.type.vim.ui.select.Opts, on_choice:(?item:Null<T>, ?idx:Null<Int>) -> Dynamic):Dynamic {
		final items:nvim.helper.Native.LuaArray<T> = items;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.ui.select.Opts> = opts;
		return __select(items, opts, on_choice);
	}

}