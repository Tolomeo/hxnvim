package nvim.type.vim._core;

@:structInit class Stringbuffer {
	@:native("__tostring")
	@:luaDotMethod
	private extern function ____tostring(self:nvim.type.vim._core.Stringbuffer):String;

	inline public function __tostring(self:nvim.type.vim._core.Stringbuffer):String {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim._core.Stringbuffer> = self;
		return ____tostring(self);
	}

	@:native("_peak")
	private extern function ___peak(self:nvim.type.vim._core.Stringbuffer, n:Int):String;

	/**
		 Efficiently peak at the first `n` characters of the buffer.
	**/
	inline private function _peak(self:nvim.type.vim._core.Stringbuffer, n:Int):String {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim._core.Stringbuffer> = self;
		return ___peak(self, n);
	}

	extern private var buf : lua.Table<Int, String>;

	@:native("get")
	private extern function __get(self:nvim.type.vim._core.Stringbuffer, ?n:Int):String;

	inline public function get(self:nvim.type.vim._core.Stringbuffer, ?n:Int):String {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim._core.Stringbuffer> = self;
		return __get(self, n);
	}

	/**
		absolute length of the `buf`
	**/
	extern private var len : Int;

	@:native("put")
	private extern function __put(self:nvim.type.vim._core.Stringbuffer, chunk:String):nvim.type.vim._core.Stringbuffer;

	inline public function put(self:nvim.type.vim._core.Stringbuffer, chunk:String):nvim.type.vim._core.Stringbuffer {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim._core.Stringbuffer> = self;
		return __put(self, chunk);
	}

	@:native("reset")
	private extern function __reset(self:nvim.type.vim._core.Stringbuffer):nvim.type.vim._core.Stringbuffer;

	inline public function reset(self:nvim.type.vim._core.Stringbuffer):nvim.type.vim._core.Stringbuffer {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim._core.Stringbuffer> = self;
		return __reset(self);
	}

	@:native("set")
	private extern function __set(self:nvim.type.vim._core.Stringbuffer, str:String):nvim.type.vim._core.Stringbuffer;

	inline public function set(self:nvim.type.vim._core.Stringbuffer, str:String):nvim.type.vim._core.Stringbuffer {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim._core.Stringbuffer> = self;
		return __set(self, str);
	}

	@:native("skip")
	private extern function __skip(self:nvim.type.vim._core.Stringbuffer, n:Int):nvim.type.vim._core.Stringbuffer;

	inline public function skip(self:nvim.type.vim._core.Stringbuffer, n:Int):nvim.type.vim._core.Stringbuffer {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim._core.Stringbuffer> = self;
		return __skip(self, n);
	}

	extern private var skip_ptr : Int;

	@:native("tostring")
	private extern function __tostring(self:nvim.type.vim._core.Stringbuffer):String;

	inline public function tostring(self:nvim.type.vim._core.Stringbuffer):String {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim._core.Stringbuffer> = self;
		return __tostring(self);
	}

}