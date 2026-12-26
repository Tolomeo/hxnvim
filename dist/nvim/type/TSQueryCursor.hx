package nvim.type;

@:structInit class TSQueryCursor {
	@:native("next_capture")
	private extern function __next_capture(self:nvim.type.TSQueryCursor):nvim.helper.Multireturn<Int, nvim.type.TSNode, nvim.type.TSQueryMatch, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	inline public function next_capture(self:nvim.type.TSQueryCursor):nvim.helper.Multireturn.Return3<Int, nvim.type.TSNode, nvim.type.TSQueryMatch> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSQueryCursor> = self;
		return __next_capture(self);
	}

	@:native("next_match")
	private extern function __next_match(self:nvim.type.TSQueryCursor):nvim.type.TSQueryMatch;

	inline public function next_match(self:nvim.type.TSQueryCursor):nvim.type.TSQueryMatch {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSQueryCursor> = self;
		return __next_match(self);
	}

	@:native("remove_match")
	@:luaDotMethod
	private extern function __remove_match(self:nvim.type.TSQueryCursor, id:Int):Dynamic;

	inline public function remove_match(self:nvim.type.TSQueryCursor, id:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSQueryCursor> = self;
		return __remove_match(self, id);
	}

}