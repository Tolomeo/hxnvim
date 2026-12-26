package nvim.type.vim;

@:structInit class VersionRange {
	extern public var from : nvim.type.vim.Version;

	@:native("has")
	private extern function __has(self:nvim.type.vim.VersionRange, version:haxe.extern.EitherType<String, nvim.type.vim.Version>):Bool;

	/**
		 Check if a version is in the range (inclusive `from`, exclusive `to`).
		
		 Example:
		
		 ```lua
		 local r = vim.version.range('1.0.0 - 2.0.0')
		 print(r:has('1.9.9'))       -- true
		 print(r:has('2.0.0'))       -- false
		 print(r:has(vim.version())) -- check against current Nvim version
		 ```
		
		 Or use cmp(), le(), lt(), ge(), gt(), and/or eq() to compare a version
		 against `.to` and `.from` directly:
		
		 ```lua
		 local r = vim.version.range('1.0.0 - 2.0.0') -- >=1.0, <2.0
		 print(vim.version.ge({1,0,3}, r.from) and vim.version.lt({1,0,3}, r.to))
		 ```
		
		 @see # https://github.com/npm/node-semver#ranges
		 @since 11
	**/
	inline public function has(self:nvim.type.vim.VersionRange, version:haxe.extern.EitherType<String, nvim.type.vim.Version>):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.VersionRange> = self;
		return __has(self, version);
	}

	@:optional
	extern public var to : Null<nvim.type.vim.Version>;

}