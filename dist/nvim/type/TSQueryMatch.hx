package nvim.type;

@:structInit class TSQueryMatch {
	@:native("captures")
	@:luaDotMethod
	private extern function __captures(self:nvim.type.TSQueryMatch):lua.Table<Int, lua.Table<Int, nvim.type.TSNode>>;

	inline public function captures(self:nvim.type.TSQueryMatch):lua.Table<Int, lua.Table<Int, nvim.type.TSNode>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSQueryMatch> = self;
		return __captures(self);
	}

	@:native("info")
	private extern function __info():nvim.helper.Multireturn<Int, Int, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	inline public function info():nvim.helper.Multireturn.Return2<Int, Int> {
		return __info();
	}

}