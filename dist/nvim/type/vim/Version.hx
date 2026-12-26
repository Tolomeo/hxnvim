package nvim.type.vim;

@:structInit class Version {
	extern public var 1 : Float;

	extern public var 2 : Float;

	extern public var 3 : Float;

	@:native("__eq")
	private extern function ____eq(self:nvim.type.vim.Version, other:nvim.type.vim.Version):Bool;

	inline public function __eq(self:nvim.type.vim.Version, other:nvim.type.vim.Version):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.Version> = self;
		final other:nvim.helper.Native.LuaObject<nvim.type.vim.Version> = other;
		return ____eq(self, other);
	}

	extern public var __index : haxe.extern.EitherType<(self:nvim.type.vim.Version, key:Any) -> Float, nvim.type.vim.Version>;

	@:native("__le")
	private extern function ____le(self:nvim.type.vim.Version, other:nvim.type.vim.Version):Bool;

	inline public function __le(self:nvim.type.vim.Version, other:nvim.type.vim.Version):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.Version> = self;
		final other:nvim.helper.Native.LuaObject<nvim.type.vim.Version> = other;
		return ____le(self, other);
	}

	@:native("__lt")
	private extern function ____lt(self:nvim.type.vim.Version, other:nvim.type.vim.Version):Bool;

	inline public function __lt(self:nvim.type.vim.Version, other:nvim.type.vim.Version):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.Version> = self;
		final other:nvim.helper.Native.LuaObject<nvim.type.vim.Version> = other;
		return ____lt(self, other);
	}

	@:native("__newindex")
	private extern function ____newindex(self:nvim.type.vim.Version, key:Any, value:Any):Dynamic;

	inline public function __newindex(self:nvim.type.vim.Version, key:Any, value:Any):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.Version> = self;
		return ____newindex(self, key, value);
	}

	@:native("__tostring")
	private extern function ____tostring(self:nvim.type.vim.Version):String;

	inline public function __tostring(self:nvim.type.vim.Version):String {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.Version> = self;
		return ____tostring(self);
	}

	@:optional
	extern public var build : Null<String>;

	extern public var major : Float;

	extern public var minor : Float;

	extern public var patch : Float;

	@:optional
	extern public var prerelease : Null<String>;

}