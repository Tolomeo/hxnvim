package nvim.vim.treesitter;

@:native("vim.treesitter._range") extern class Range {
	@:native("add_bytes")
	private static function __add_bytes(source:haxe.extern.EitherType<String, Int>, range:nvim.type.Range):nvim.type.Range6;

	inline static function add_bytes(source:haxe.extern.EitherType<String, Int>, range:nvim.type.Range):nvim.type.Range6 {
		final range:nvim.helper.Native.LuaObject<nvim.type.Range> = range;
		return __add_bytes(source, range);
	}

	static var cmp_pos : nvim.vim.treesitter._range.CmpPos;

	@:native("contains")
	private static function __contains(r1:nvim.type.Range, r2:nvim.type.Range):Bool;

	/**
		@*return* `whether` — r1 contains r2
	**/
	inline static function contains(r1:nvim.type.Range, r2:nvim.type.Range):Bool {
		final r1:nvim.helper.Native.LuaObject<nvim.type.Range> = r1;
		final r2:nvim.helper.Native.LuaObject<nvim.type.Range> = r2;
		return __contains(r1, r2);
	}

	@:native("equal")
	private static function __equal(r1:nvim.type.Range4, r2:nvim.type.Range4):Bool;

	inline static function equal(r1:nvim.type.Range4, r2:nvim.type.Range4):Bool {
		final r1:nvim.helper.Native.LuaObject<nvim.type.Range4> = r1;
		final r2:nvim.helper.Native.LuaObject<nvim.type.Range4> = r2;
		return __equal(r1, r2);
	}

	@:native("intercepts")
	private static function __intercepts(r1:nvim.type.Range, r2:nvim.type.Range):Bool;

	inline static function intercepts(r1:nvim.type.Range, r2:nvim.type.Range):Bool {
		final r1:nvim.helper.Native.LuaObject<nvim.type.Range> = r1;
		final r2:nvim.helper.Native.LuaObject<nvim.type.Range> = r2;
		return __intercepts(r1, r2);
	}

	@:native("intersection")
	@:overload(function (r1:nvim.type.Range4, r2:nvim.type.Range4) : Null<nvim.type.Range4> {})
	private static function __intersection(r1:nvim.type.Range6, r2:nvim.type.Range6):Null<nvim.type.Range6>;

	overload inline static function intersection(r1:nvim.type.Range6, r2:nvim.type.Range6):Null<nvim.type.Range6> {
		final r1:nvim.helper.Native.LuaObject<nvim.type.Range6> = r1;
		final r2:nvim.helper.Native.LuaObject<nvim.type.Range6> = r2;
		return __intersection(r1, r2);
	}

	overload inline static function intersection(r1:nvim.type.Range4, r2:nvim.type.Range4):Null<nvim.type.Range4> {
		final r1:nvim.helper.Native.LuaObject<nvim.type.Range4> = r1;
		final r2:nvim.helper.Native.LuaObject<nvim.type.Range4> = r2;
		return __intersection(r1, r2);
	}

	@:native("unpack4")
	private static function __unpack4(r:nvim.type.Range):nvim.helper.Multireturn<Int, Int, Int, Int, nvim.helper.Nothing, nvim.helper.Nothing>;

	inline static function unpack4(r:nvim.type.Range):nvim.helper.Multireturn.Return4<Int, Int, Int, Int> {
		final r:nvim.helper.Native.LuaObject<nvim.type.Range> = r;
		return __unpack4(r);
	}

	@:native("unpack6")
	private static function __unpack6(r:nvim.type.Range6):nvim.helper.Multireturn<Int, Int, Int, Int, Int, Int>;

	inline static function unpack6(r:nvim.type.Range6):nvim.helper.Multireturn.Return6<Int, Int, Int, Int, Int, Int> {
		final r:nvim.helper.Native.LuaObject<nvim.type.Range6> = r;
		return __unpack6(r);
	}

	/**
		Check if a variable is a valid range object
	**/
	static function validate(r:Any):Bool;

}