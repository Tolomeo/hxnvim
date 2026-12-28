package nvim.type;

@:structInit class TSQueryCursor {
	@:native("next_capture")
	private extern function __next_capture():nvim.helper.Multireturn<Int, nvim.type.TSNode, nvim.type.TSQueryMatch, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	inline public function next_capture():nvim.helper.Multireturn.Return3<Int, nvim.type.TSNode, nvim.type.TSQueryMatch> {
		return __next_capture();
	}

	extern public function next_match():nvim.type.TSQueryMatch;

	@:native("remove_match")
	@:luaDotMethod
	private extern function __remove_match(self:nvim.type.TSQueryCursor, id:Int):Dynamic;

	inline public function remove_match(self:nvim.type.TSQueryCursor, id:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSQueryCursor> = self;
		return __remove_match(self, id);
	}

}