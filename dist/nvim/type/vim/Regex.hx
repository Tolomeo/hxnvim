package nvim.type.vim;

/**
	 @nodoc
**/
@:structInit class Regex {
	@:native("match_line")
	private extern function __match_line(self:nvim.type.vim.Regex, buf:Int, line_idx:Int, ?start:Int, ?end_:Int):nvim.helper.Multireturn<Null<Int>, Null<Int>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Matches line at `line_idx` (zero-based) in buffer `buf`. Match is restricted to byte index
		 range `start` and `end_` if given, otherwise see |regex:match_str()|. Returned byte indices are
		 relative to `start` if given.
		
		@*return* — match start (byte index) relative to `start`, or `nil` if no match
		
		@*return* — match end (byte index) relative to `start`, or `nil` if no match
	**/
	inline public function match_line(self:nvim.type.vim.Regex, buf:Int, line_idx:Int, ?start:Int, ?end_:Int):nvim.helper.Multireturn.Return2<Null<Int>, Null<Int>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.Regex> = self;
		return __match_line(self, buf, line_idx, start, end_);
	}

	@:native("match_str")
	private extern function __match_str(self:nvim.type.vim.Regex, str:String):nvim.helper.Multireturn<Null<Int>, Null<Int>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Matches string `str` against this regex. To match the string precisely, surround the regex with
		 "^" and "$". Returns the byte indices for the start and end of the match, or `nil` if there is
		 no match. Because any integer is "truthy", `regex:match_str()` can be directly used as
		 a condition in an if-statement.
		
		@*return* — match start (byte index), or `nil` if no match
		
		@*return* — match end (byte index), or `nil` if no match
	**/
	inline public function match_str(self:nvim.type.vim.Regex, str:String):nvim.helper.Multireturn.Return2<Null<Int>, Null<Int>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.Regex> = self;
		return __match_str(self, str);
	}

}