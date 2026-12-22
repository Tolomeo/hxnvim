package nvim.vim;

@:native("vim.version") extern class Version {
	/**
		
		 Creates a new Version object, or returns `nil` if `version` is invalid.
		
		@*param* `strict` — Reject "1.0", "0-x", "3.2a" or other non-conforming version strings
		
		 Adapted from https://github.com/folke/lazy.nvim
	**/
	static private function _version(version:haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table<Int, Float>, nvim.type.vim.Version>>, ?strict:Bool):Null<nvim.type.vim.Version>;

	/**
		 Parses and compares two version objects (the result of |vim.version.parse()|, or
		 specified literally as a `{major, minor, patch}` tuple, e.g. `{1, 0, 3}`).
		
		 Example:
		
		 ```lua
		 if vim.version.cmp({1,0,3}, {0,2,1}) == 0 then
		   -- ...
		 end
		 local v1 = vim.version.parse('1.0.3-pre')
		 local v2 = vim.version.parse('0.2.1')
		 if vim.version.cmp(v1, v2) == 0 then
		   -- ...
		 end
		 ```
		
		 @note Per semver, build metadata is ignored when comparing two otherwise-equivalent versions.
		 @since 11
		
		@*param* `v1` — Version object.
		
		@*param* `v2` — Version to compare with `v1`.
		
		@*return* — -1 if `v1 < v2`, 0 if `v1 == v2`, 1 if `v1 > v2`.
	**/
	static function cmp(v1:haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table<Int, Float>, nvim.type.vim.Version>>, v2:haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table<Int, Float>, nvim.type.vim.Version>>):Int;

	/**
		Returns `true` if the given versions are equal. See |vim.version.cmp()| for usage.
	**/
	static function eq(v1:haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table<Int, Float>, nvim.type.vim.Version>>, v2:haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table<Int, Float>, nvim.type.vim.Version>>):Bool;

	/**
		Returns `true` if `v1 >= v2`. See |vim.version.cmp()| for usage.
	**/
	static function ge(v1:haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table<Int, Float>, nvim.type.vim.Version>>, v2:haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table<Int, Float>, nvim.type.vim.Version>>):Bool;

	/**
		Returns `true` if `v1 > v2`. See |vim.version.cmp()| for usage.
	**/
	static function gt(v1:haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table<Int, Float>, nvim.type.vim.Version>>, v2:haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table<Int, Float>, nvim.type.vim.Version>>):Bool;

	@:native("intersect")
	private static function __intersect(r1:nvim.type.vim.VersionRange, r2:nvim.type.vim.VersionRange):Null<nvim.type.vim.VersionRange>;

	/**
		 Computes the common range shared by the given ranges.
		
		 @since 14
		
		@*param* `r1` — First range to intersect.
		
		@*param* `r2` — Second range to intersect.
		
		@*return* `Maximal` — range that is present inside both `r1` and `r2`.
		
		   `nil` if such range does not exist.
	**/
	inline static function intersect(r1:nvim.type.vim.VersionRange, r2:nvim.type.vim.VersionRange):Null<nvim.type.vim.VersionRange> {
		final r1:nvim.helper.Native.LuaObject<nvim.type.vim.VersionRange> = r1;
		final r2:nvim.helper.Native.LuaObject<nvim.type.vim.VersionRange> = r2;
		return __intersect(r1, r2);
	}

	@:native("last")
	private static function __last<T:(nvim.type.vim.Version)>(versions:lua.Table<Int, T>):Null<T>;

	/**
		TODO: generalize this, move to func.lua
	**/
	inline static function last<T:(nvim.type.vim.Version)>(versions:Array<T>):Null<T> {
		final versions:nvim.helper.Native.LuaArray<T> = versions;
		return __last(versions);
	}

	/**
		Returns `true` if `v1 <= v2`. See |vim.version.cmp()| for usage.
	**/
	static function le(v1:haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table<Int, Float>, nvim.type.vim.Version>>, v2:haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table<Int, Float>, nvim.type.vim.Version>>):Bool;

	/**
		Returns `true` if `v1 < v2`. See |vim.version.cmp()| for usage.
	**/
	static function lt(v1:haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table<Int, Float>, nvim.type.vim.Version>>, v2:haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table<Int, Float>, nvim.type.vim.Version>>):Bool;

	@:native("parse")
	private static function __parse(version:String, ?opts:nvim.type.vim.version.parse.Opts):Null<nvim.type.vim.Version>;

	/**
		 Parses a semantic version string and returns a version object which can be used with other
		 `vim.version` functions. For example "1.0.1-rc1+build.2" returns:
		
		 ```
		 { major = 1, minor = 0, patch = 1, prerelease = "rc1", build = "build.2" }
		 ```
		
		
		@*param* `version` — Version string to parse.
		
		@*param* `opts` — Options for parsing.
		
		@*return* — `Version` object or `nil` if input is invalid.
	**/
	inline static function parse(version:String, ?opts:nvim.type.vim.version.parse.Opts):Null<nvim.type.vim.Version> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.version.parse.Opts> = opts;
		return __parse(version, opts);
	}

	/**
		 Parses a semver |version-range| "spec" and returns |vim.VersionRange| object:
		 @since 11
		
		@*param* `spec` — Version range "spec"
		
		 Adapted from https://github.com/folke/lazy.nvim
	**/
	static function range(spec:String):Null<nvim.type.vim.VersionRange>;

}