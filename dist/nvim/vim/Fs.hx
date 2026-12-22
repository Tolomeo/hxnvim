package nvim.vim;

@:native("vim.fs") extern class Fs {
	/**
		 Converts `path` to an absolute path. Expands tilde (~) at the beginning of the path
		 to the user's home directory. Does not check if the path exists, normalize the path, resolve
		 symlinks or hardlinks (including `.` and `..`), or expand environment variables. If the path is
		 already absolute, it is returned unchanged. Also converts `\` path separators to `/`.
		
		 @since 13
		
		@*param* `path` — Path
		
		@*return* `Absolute` — path
	**/
	static function abspath(path:String):String;

	/**
		 Gets the basename of the given path (not expanded/resolved).
		
		@*param* `file` — Path
		
		@*return* `Basename` — of {file}
	**/
	static function basename<T:(String, Void)>(file:T):T;

	@:native("dir")
	private static function __dir(path:String, ?opts:nvim.type.vim.fs.dir.Opts):nvim.type.Iterator_;

	/**
		 Gets an iterator over items found in `path` (normalized via |vim.fs.normalize()|).
		
		@*param* `path` — Directory to iterate over, normalized via |vim.fs.normalize()|.
		
		@*param* `opts` — Optional keyword arguments:
		
		@*return* `over` — items in {path}. Each iteration yields two values: "name" and "type".
		
		        "name" is the basename of the item relative to {path}.
		        "type" is one of the following:
		        "file", "directory", "link", "fifo", "socket", "char", "block", "unknown".
	**/
	inline static function dir(path:String, ?opts:nvim.type.vim.fs.dir.Opts):nvim.type.Iterator_ {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.fs.dir.Opts> = opts;
		return __dir(path, opts);
	}

	/**
		 Gets the parent directory of the given path (not expanded/resolved, the caller must do that).
		
		@*param* `file` — Path
		
		@*return* `Parent` — directory of {file}
	**/
	static function dirname<T:(String, Void)>(file:T):T;

	@:native("ext")
	private static function __ext(file:String, ?opts:lua.Table.AnyTable):String;

	/**
		 Return the file's last extension, if any.
		
		 Similar to |fnamemodify()| with the |::e| modifier. The extension does not include a leading
		 period.
		
		 Examples:
		
		 ```lua
		 vim.fs.ext('archive.tar.gz') -- 'gz'
		 vim.fs.ext('~/.git') -- ''
		 vim.fs.ext('plugin/myplug.lua') -- 'lua'
		 ```
		
		@*param* `file` — Path
		
		@*param* `opts` — Reserved for future use
		
		@*return* `Extension` — of {file}
	**/
	inline static function ext(file:String, ?opts:lua.Table.AnyTable):String {
		final opts:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = opts;
		return __ext(file, opts);
	}

	@:native("find")
	private static function __find(names:haxe.extern.EitherType<String, haxe.extern.EitherType<(name:String, path:String) -> Bool, lua.Table<Int, String>>>, ?opts:nvim.type.vim.fs.find.Opts):lua.Table<Int, String>;

	/**
		 Find files or directories (or other items as specified by `opts.type`) in the given path.
		
		 Finds items given in {names} starting from {path}. If {upward} is "true"
		 then the search traverses upward through parent directories; otherwise,
		 the search traverses downward. Note that downward searches are recursive
		 and may search through many directories! If {stop} is non-nil, then the
		 search stops when the directory given in {stop} is reached. The search
		 terminates when {limit} (default 1) matches are found. You can set {type}
		 to "file", "directory", "link", "socket", "char", "block", or "fifo"
		 to narrow the search to find only that type.
		
		 Examples:
		
		 ```lua
		 -- List all test directories under the runtime directory.
		 local dirs = vim.fs.find(
		   { 'test', 'tst', 'testdir' },
		   { limit = math.huge, type = 'directory', path = './runtime/' }
		 )
		
		 -- Get all "lib/*.cpp" and "lib/*.hpp" files, using Lua patterns.
		 -- Or use `vim.glob.to_lpeg(…):match(…)` for glob/wildcard matching.
		 local files = vim.fs.find(function(name, path)
		   return name:match('.*%.[ch]pp$') and path:match('[/\\]lib$')
		 end, { limit = math.huge, type = 'file' })
		 ```
		
		@*param* `names` — Names of the items to find.
		
		             Must be base names, paths and globs are not supported when {names} is a string or a table.
		             If {names} is a function, it is called for each traversed item with args:
		             - name: base name of the current item
		             - path: full path of the current item
		
		             The function should return `true` if the given item is considered a match.
		
		@*param* `opts` — Optional keyword arguments:
		
		@*return* — Normalized paths |vim.fs.normalize()| of all matching items
	**/
	inline static function find(names:haxe.extern.EitherType<String, haxe.extern.EitherType<(name:String, path:String) -> Bool, lua.Table<Int, String>>>, ?opts:nvim.type.vim.fs.find.Opts):lua.Table<Int, String> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.fs.find.Opts> = opts;
		return __find(names, opts);
	}

	/**
		 Concatenates partial paths (one absolute or relative path followed by zero or more relative
		 paths). Slashes are normalized: redundant slashes are removed, and (on Windows) backslashes are
		 replaced with forward-slashes. Empty segments are removed. Paths are not expanded/resolved.
		
		 Examples:
		 - "foo/", "/bar" => "foo/bar"
		 - "", "after/plugin" => "after/plugin"
		 - Windows: "a\foo\", "\bar" => "a/foo/bar"
	**/
	static function joinpath(___:haxe.Rest<String>):String;

	@:native("normalize")
	private static function __normalize(path:String, ?opts:nvim.type.vim.fs.normalize.Opts):String;

	/**
		 Normalize a path to a standard format. A tilde (~) character at the beginning of the path is
		 expanded to the user's home directory and environment variables are also expanded. "." and ".."
		 components are also resolved, except when the path is relative and trying to resolve it would
		 result in an absolute path.
		 - "." as the only part in a relative path:
		   - "." => "."
		   - "././" => "."
		 - ".." when it leads outside the current directory
		   - "foo/../../bar" => "../bar"
		   - "../../foo" => "../../foo"
		 - ".." in the root directory returns the root directory.
		   - "/../../" => "/"
		
		 On Windows, backslash (\) characters are converted to forward slashes (/).
		
		 Examples:
		 ```lua
		 [[C:\Users\jdoe]]                         => "C:/Users/jdoe"
		 "~/src/neovim"                            => "/home/jdoe/src/neovim"
		 "$XDG_CONFIG_HOME/nvim/init.vim"          => "/Users/jdoe/.config/nvim/init.vim"
		 "~/src/nvim/api/../tui/./tui.c"           => "/home/jdoe/src/nvim/tui/tui.c"
		 "./foo/bar"                               => "foo/bar"
		 "foo/../../../bar"                        => "../../bar"
		 "/home/jdoe/../../../bar"                 => "/bar"
		 "C:foo/../../baz"                         => "C:../baz"
		 "C:/foo/../../baz"                        => "C:/baz"
		 [[\\?\UNC\server\share\foo\..\..\..\bar]] => "//?/UNC/server/share/bar"
		 ```
		
		@*param* `path` — Path to normalize
		
		@*return* — : Normalized path
	**/
	inline static function normalize(path:String, ?opts:nvim.type.vim.fs.normalize.Opts):String {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.fs.normalize.Opts> = opts;
		return __normalize(path, opts);
	}

	@:native("parents")
	private static function __parents(start:String):nvim.helper.Multireturn<(_:Any, dir:String) -> Null<String>, nvim.helper.Nothing, Null<String>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Iterate over all the parents of the given path (not expanded/resolved, the caller must do that).
		
		 Example:
		
		 ```lua
		 local root_dir
		 for dir in vim.fs.parents(vim.api.nvim_buf_get_name(0)) do
		   if vim.fn.isdirectory(dir .. '/.git') == 1 then
		     root_dir = dir
		     break
		   end
		 end
		
		 if root_dir then
		   print('Found git repository at', root_dir)
		 end
		 ```
		
		@*param* `start` — Initial path.
		
		@*return* — Iterator
		
		@*return*
		
		@*return*
	**/
	inline static function parents(start:String):nvim.helper.Multireturn.Return3<(_:Any, dir:String) -> Null<String>, nvim.helper.Nothing, Null<String>> {
		return __parents(start);
	}

	@:native("relpath")
	private static function __relpath(base:String, target:String, ?opts:lua.Table.AnyTable):Null<String>;

	/**
		 Gets `target` path relative to `base`, or `nil` if `base` is not an ancestor.
		
		 Example:
		
		 ```lua
		 vim.fs.relpath('/var', '/var/lib') -- 'lib'
		 vim.fs.relpath('/var', '/usr/bin') -- nil
		 ```
		
		 @since 13
		
		@*param* `opts` — Reserved for future use
	**/
	inline static function relpath(base:String, target:String, ?opts:lua.Table.AnyTable):Null<String> {
		final opts:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = opts;
		return __relpath(base, target, opts);
	}

	@:native("rm")
	private static function __rm(path:String, ?opts:nvim.type.vim.fs.rm.Opts):Dynamic;

	/**
		 Removes a file or directory.
		
		 Removes symlinks without touching the origin. To remove the origin, resolve it explicitly
		 with |uv.fs_realpath()|:
		 ```lua
		 vim.fs.rm(vim.uv.fs_realpath('symlink-dir'), { recursive = true })
		 ```
		
		 @since 13
		
		@*param* `path` — Path to remove (not expanded/resolved).
	**/
	inline static function rm(path:String, ?opts:nvim.type.vim.fs.rm.Opts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.fs.rm.Opts> = opts;
		return __rm(path, opts);
	}

	/**
		 Find the first parent directory containing a specific "marker", relative to a file path or
		 buffer.
		
		 If the buffer is unnamed (has no backing file) or has a non-empty 'buftype' then the search
		 begins from Nvim's |current-directory|.
		
		 Examples:
		
		 ```lua
		 -- Find the root of a Python project, starting from file 'main.py'
		 vim.fs.root(vim.fs.joinpath(vim.env.PWD, 'main.py'), {'pyproject.toml', 'setup.py' })
		
		 -- Find the root of a git repository
		 vim.fs.root(0, '.git')
		
		 -- Find the parent directory containing any file with a .csproj extension
		 vim.fs.root(0, function(name, path)
		   return vim.fs.ext(name) == 'csproj'
		 end)
		
		 -- Find the first ancestor directory containing EITHER "stylua.toml" or ".luarc.json"; if
		 -- not found, find the first ancestor containing ".git":
		 vim.fs.root(0, { { 'stylua.toml', '.luarc.json' }, '.git' })
		 ```
		
		 @since 12
		
		@*param* `source` — Buffer number (0 for current buffer) or file path (absolute or
		
		               relative, expanded via `abspath()`) to begin the search from.
		               Filename, function, or list thereof, that decides how to find the root. To
		               indicate "equal priority", specify items in a nested list `{ { 'a.txt', 'b.lua' }, … }`.
		               A function item must return true if `name` and `path` are a match. Each item
		               (which may itself be a nested list) is evaluated in-order against all ancestors,
		               until a match is found.
		
		@*return* — Directory path containing one of the given markers, or nil if no directory was
		
		                   found.
	**/
	static function root(source:haxe.extern.EitherType<String, Int>, marker:haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table<Int, haxe.extern.EitherType<String, haxe.extern.EitherType<(name:String, path:String) -> Bool, lua.Table<Int, String>>>>, (name:String, path:String) -> Bool>>):Null<String>;

}