package nvim.type;

@:structInit class TSParser {
	@:native("_logger")
	@:luaDotMethod
	private extern function ___logger(self:nvim.type.TSParser):nvim.type.TSLoggerCallback;

	inline public function _logger(self:nvim.type.TSParser):nvim.type.TSLoggerCallback {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSParser> = self;
		return ___logger(self);
	}

	@:native("_set_logger")
	@:luaDotMethod
	private extern function ___set_logger(self:nvim.type.TSParser, lex:Bool, parse:Bool, cb:nvim.type.TSLoggerCallback):Dynamic;

	inline public function _set_logger(self:nvim.type.TSParser, lex:Bool, parse:Bool, cb:nvim.type.TSLoggerCallback):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSParser> = self;
		final cb:nvim.helper.Native.LuaObject<nvim.type.TSLoggerCallback> = cb;
		return ___set_logger(self, lex, parse, cb);
	}

	@:native("included_ranges")
	@:luaDotMethod
	private extern function __included_ranges(self:nvim.type.TSParser, ?include_bytes:Bool):lua.Table<Int, Int>;

	inline public function included_ranges(self:nvim.type.TSParser, ?include_bytes:Bool):lua.Table<Int, Int> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSParser> = self;
		return __included_ranges(self, include_bytes);
	}

	@:native("parse")
	@:luaDotMethod
	private extern function __parse(self:nvim.type.TSParser, ?tree:nvim.type.TSTree, source:haxe.extern.EitherType<String, Int>, include_bytes:Bool, ?timeout_ns:Int):nvim.helper.Multireturn<Null<nvim.type.TSTree>, lua.Table<Int, haxe.extern.EitherType<nvim.type.Range4, nvim.type.Range6>>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	inline public function parse(self:nvim.type.TSParser, ?tree:nvim.type.TSTree, source:haxe.extern.EitherType<String, Int>, include_bytes:Bool, ?timeout_ns:Int):nvim.helper.Multireturn.Return2<Null<nvim.type.TSTree>, lua.Table<Int, haxe.extern.EitherType<nvim.type.Range4, nvim.type.Range6>>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSParser> = self;
		final tree:nvim.helper.Native.LuaObject<nvim.type.TSTree> = tree;
		return __parse(self, tree, source, include_bytes, timeout_ns);
	}

	@:native("reset")
	@:luaDotMethod
	private extern function __reset(self:nvim.type.TSParser):Dynamic;

	inline public function reset(self:nvim.type.TSParser):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSParser> = self;
		return __reset(self);
	}

	@:native("set_included_ranges")
	@:luaDotMethod
	private extern function __set_included_ranges(self:nvim.type.TSParser, ranges:lua.Table<Int, haxe.extern.EitherType<nvim.type.Range6, nvim.type.TSNode>>):Dynamic;

	inline public function set_included_ranges(self:nvim.type.TSParser, ranges:Array<haxe.extern.EitherType<nvim.type.Range6, nvim.type.TSNode>>):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSParser> = self;
		final ranges:nvim.helper.Native.LuaArray<haxe.extern.EitherType<nvim.type.Range6, nvim.type.TSNode>> = ranges;
		return __set_included_ranges(self, ranges);
	}

}