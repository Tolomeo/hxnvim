package nvim.vim;

@:native("vim.loader") extern class Loader {
	@:native("_inspect")
	private static function ___inspect(?opts:{ @:optional
	var print : Null<Bool>; }):nvim.type.vim.loader.Stats;

	/**
		 Prints all cache stats
	**/
	inline static private function _inspect(?opts:{ @:optional
	var print : Null<Bool>; }):nvim.type.vim.loader.Stats {
		final opts:nvim.helper.Native.LuaObject<{ @:optional
var print : Null<Bool>; }> = opts;
		return ___inspect(opts);
	}

	@:native("_profile")
	private static function ___profile(?opts:nvim.type.vim.loader._profile.Opts):Dynamic;

	/**
		 Debug function that wraps all loaders and tracks stats
		 Must be called before vim.loader.enable()
	**/
	inline static private function _profile(?opts:nvim.type.vim.loader._profile.Opts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.loader._profile.Opts> = opts;
		return ___profile(opts);
	}

	@:deprecated
	static function disable():Dynamic;

	/**
		 Enables or disables the experimental Lua module loader:
		
		 Enable (`enable=true`):
		 * overrides |loadfile()|
		 * adds the Lua loader using the byte-compilation cache
		 * adds the libs loader
		 * removes the default Nvim loader
		
		 Disable (`enable=false`):
		 * removes the loaders
		 * adds the default Nvim loader
		
		 @since 0
		
		@*param* `enable` — true/nil to enable, false to disable
	**/
	static function enable(?enable:Bool):Dynamic;

	@:optional
	static private var enabled : Null<Bool>;

	@:native("find")
	private static function __find(modname:String, ?opts:nvim.type.vim.loader.find.Opts):lua.Table<Int, nvim.type.vim.loader.ModuleInfo>;

	/**
		 Finds Lua modules for the given module name.
		
		 @since 0
		
		@*param* `modname` — Module name, or `"*"` to find the top-level modules instead
		
		@*param* `opts` — Options for finding a module:
	**/
	inline static function find(modname:String, ?opts:nvim.type.vim.loader.find.Opts):lua.Table<Int, nvim.type.vim.loader.ModuleInfo> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.loader.find.Opts> = opts;
		return __find(modname, opts);
	}

	static private var path : String;

	/**
		 Resets the cache for the path, or all the paths if path is nil.
		
		 @since 0
		
		@*param* `path` — path to reset
	**/
	static function reset(?path:String):Dynamic;

}