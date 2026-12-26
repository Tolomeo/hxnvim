package nvim.type.vim;

/**
	 Represents a range. Call `vim.range()` to create a new range.
	
	 A range contains a start and end position (see |vim.Pos|). The end position is exclusive.
	 Positions must have the same optional fields.
	
	 May include optional fields that enable additional capabilities, such as format conversions.
	
	 Example:
	 ```lua
	 local pos1 = vim.pos(0, 3, 5)
	 local pos2 = vim.pos(0, 4, 0)
	
	 -- Create a range from two positions.
	 local range1 = vim.range(pos1, pos2)
	 -- Or create a range from four integers representing start and end positions.
	 local range2 = vim.range(0, 3, 5, 4, 0)
	
	 -- Because `vim.Range` is end exclusive, `range1` and `range2` both represent
	 -- a range starting at the row 3, column 5 and ending at where the row 3 ends
	 -- (including the newline at the end of line 3).
	
	 -- Operators are overloaded for comparing two `vim.Pos` objects.
	 if range1 == range2 then
	   print("range1 and range2 are the same range")
	 end
	 ```
	
**/
@:structInit class Range {
	/**
		underlying representation of start_row
	**/
	extern private var 1 : Int;

	/**
		underlying representation of start_col
	**/
	extern private var 2 : Int;

	/**
		underlying representation of end_row
	**/
	extern private var 3 : Int;

	/**
		underlying representation of end_col
	**/
	extern private var 4 : Int;

	/**
		underlying representation of buf
	**/
	extern private var 5 : Int;

	@:native("__eq")
	@:luaDotMethod
	private extern function ____eq(r1:nvim.type.vim.Range, r2:nvim.type.vim.Range):Bool;

	inline private function __eq(r1:nvim.type.vim.Range, r2:nvim.type.vim.Range):Bool {
		final r1:nvim.helper.Native.LuaObject<nvim.type.vim.Range> = r1;
		final r2:nvim.helper.Native.LuaObject<nvim.type.vim.Range> = r2;
		return ____eq(r1, r2);
	}

	@:native("__le")
	@:luaDotMethod
	private extern function ____le(r1:nvim.type.vim.Range, r2:nvim.type.vim.Range):Bool;

	inline private function __le(r1:nvim.type.vim.Range, r2:nvim.type.vim.Range):Bool {
		final r1:nvim.helper.Native.LuaObject<nvim.type.vim.Range> = r1;
		final r2:nvim.helper.Native.LuaObject<nvim.type.vim.Range> = r2;
		return ____le(r1, r2);
	}

	@:native("__lt")
	@:luaDotMethod
	private extern function ____lt(r1:nvim.type.vim.Range, r2:nvim.type.vim.Range):Bool;

	inline private function __lt(r1:nvim.type.vim.Range, r2:nvim.type.vim.Range):Bool {
		final r1:nvim.helper.Native.LuaObject<nvim.type.vim.Range> = r1;
		final r2:nvim.helper.Native.LuaObject<nvim.type.vim.Range> = r2;
		return ____lt(r1, r2);
	}

	/**
		Optional buffer handle.
	**/
	extern public var buf : Int;

	@:native("cursor")
	@:luaDotMethod
	private extern function __cursor(buf:Int, start_pos:lua.Table.AnyTable, end_pos:lua.Table.AnyTable):nvim.type.vim.Range;

	/**
		 Creates a new |vim.Range| from mark-like range (see |api-indexing|).
		
		 Example:
		 ```lua
		 local start = vim.api.nvim_win_get_cursor(0)
		 -- move the cursor
		 local end_ = vim.api.nvim_win_get_cursor(0)
		
		 local range = vim.range.cursor(0, start, end_)
		 ```
	**/
	inline public function cursor(buf:Int, start_pos:lua.Table.AnyTable, end_pos:lua.Table.AnyTable):nvim.type.vim.Range {
		final start_pos:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = start_pos;
		final end_pos:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = end_pos;
		return __cursor(buf, start_pos, end_pos);
	}

	/**
		0-based byte index.
	**/
	extern public var end_col : Int;

	/**
		0-based byte index.
	**/
	extern public var end_row : Int;

	/**
		 Creates a new |vim.Range| from extmark range (see |api-indexing|).
		
		 Example:
		 ```lua
		 local range = vim.range.extmark(0, 3, 5, 4, 0)
		 ```
	**/
	@:luaDotMethod
	extern public function extmark(buf:Int, start_row:Int, start_col:Int, end_row:Int, end_col:Int):nvim.type.vim.Range;

	@:native("has")
	@:luaDotMethod
	private extern function __has(outer:nvim.type.vim.Range, inner:haxe.extern.EitherType<nvim.type.vim.Pos, nvim.type.vim.Range>):Bool;

	/**
		 Checks whether {outer} range contains {inner} range or position.
		
		@*return* — `true` if {outer} range fully contains {inner} range or position.
	**/
	inline public function has(outer:nvim.type.vim.Range, inner:haxe.extern.EitherType<nvim.type.vim.Pos, nvim.type.vim.Range>):Bool {
		final outer:nvim.helper.Native.LuaObject<nvim.type.vim.Range> = outer;
		return __has(outer, inner);
	}

	@:native("intersect")
	@:luaDotMethod
	private extern function __intersect(r1:nvim.type.vim.Range, r2:nvim.type.vim.Range):Null<nvim.type.vim.Range>;

	/**
		 Computes the common range shared by the given ranges.
		
		@*param* `r1` — First range to intersect.
		
		@*param* `r2` — Second range to intersect
		
		@*return* `range` — that is present inside both `r1` and `r2`.
		
		                   `nil` if such range does not exist.
	**/
	inline public function intersect(r1:nvim.type.vim.Range, r2:nvim.type.vim.Range):Null<nvim.type.vim.Range> {
		final r1:nvim.helper.Native.LuaObject<nvim.type.vim.Range> = r1;
		final r2:nvim.helper.Native.LuaObject<nvim.type.vim.Range> = r2;
		return __intersect(r1, r2);
	}

	@:native("is_empty")
	@:luaDotMethod
	private extern function __is_empty(range:nvim.type.vim.Range):Bool;

	/**
		 Checks whether the given range is empty; i.e., start >= end.
		
		@*return* — `true` if the given range is empty.
	**/
	inline public function is_empty(range:nvim.type.vim.Range):Bool {
		final range:nvim.helper.Native.LuaObject<nvim.type.vim.Range> = range;
		return __is_empty(range);
	}

	@:native("lsp")
	@:luaDotMethod
	private extern function __lsp(buf:Int, range:nvim.type.lsp.Range, position_encoding:nvim.type.lsp.PositionEncodingKind):nvim.type.vim.Range;

	/**
		 Creates a new |vim.Range| from `lsp.Range`.
		
		 Example:
		 ```lua
		 local lsp_range = {
		   ['start'] = { line = 3, character = 5 },
		   ['end'] = { line = 4, character = 0 }
		 }
		
		 local range = vim.range.lsp(0, lsp_range, 'utf-16')
		 ```
		
		```lua
		-- A set of predefined position encoding kinds.
		-- 
		position_encoding:
		    | "utf-8" -- UTF8
		    | "utf-16" -- UTF16
		    | "utf-32" -- UTF32
		```
	**/
	inline public function lsp(buf:Int, range:nvim.type.lsp.Range, position_encoding:nvim.type.lsp.PositionEncodingKind):nvim.type.vim.Range {
		final range:nvim.helper.Native.LuaObject<nvim.type.lsp.Range> = range;
		final position_encoding:nvim.helper.Native.LuaObject<nvim.type.lsp.PositionEncodingKind> = position_encoding;
		return __lsp(buf, range, position_encoding);
	}

	@:luaDotMethod
	@:native("new")
	@:overload(function (start:nvim.type.vim.Pos, end_:nvim.type.vim.Pos) : nvim.type.vim.Range {})
	@:overload(function (buf:Int, start_row:Int, start_col:Int, end_row:Int, end_col:Int) : nvim.type.vim.Range {})
	extern private function new_(___:haxe.Rest<Dynamic>):nvim.type.vim.Range;

	/**
		0-based byte index.
	**/
	extern public var start_col : Int;

	/**
		0-based byte index.
	**/
	extern public var start_row : Int;

	@:native("to_cursor")
	@:luaDotMethod
	private extern function __to_cursor(range:nvim.type.vim.Range):nvim.helper.Multireturn<Int, Int, Int, Int, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Converts |vim.Range| to mark-like range (see |api-indexing|).
		
		 Example:
		 ```lua
		 local range = vim.range(0, 3, 5, 4, 0)
		
		 -- Convert to cursor range, you can call it in a method style.
		 local cursor_range = range:to_cursor()
		 ```
	**/
	inline public function to_cursor(range:nvim.type.vim.Range):nvim.helper.Multireturn.Return4<Int, Int, Int, Int> {
		final range:nvim.helper.Native.LuaObject<nvim.type.vim.Range> = range;
		return __to_cursor(range);
	}

	@:native("to_extmark")
	@:luaDotMethod
	private extern function __to_extmark(range:nvim.type.vim.Range):nvim.helper.Multireturn<Int, Int, Int, Int, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Converts |vim.Range| to extmark range (see |api-indexing|).
		
		 Example:
		 ```lua
		 local range = vim.range(0, 3, 5, 4, 0)
		
		 -- Convert to extmark range, you can call it in a method style.
		 local extmark_range = range:to_extmark()
		 ```
	**/
	inline public function to_extmark(range:nvim.type.vim.Range):nvim.helper.Multireturn.Return4<Int, Int, Int, Int> {
		final range:nvim.helper.Native.LuaObject<nvim.type.vim.Range> = range;
		return __to_extmark(range);
	}

	@:native("to_lsp")
	@:luaDotMethod
	private extern function __to_lsp(range:nvim.type.vim.Range, position_encoding:nvim.type.lsp.PositionEncodingKind):nvim.type.lsp.Range;

	/**
		 Converts |vim.Range| to `lsp.Range`.
		
		 Example:
		 ```lua
		 local range = vim.range(0, 3, 5, 4, 0)
		
		 -- Convert to LSP range, you can call it in a method style.
		 local lsp_range = range:to_lsp('utf-16')
		 ```
		
		```lua
		-- A set of predefined position encoding kinds.
		-- 
		position_encoding:
		    | "utf-8" -- UTF8
		    | "utf-16" -- UTF16
		    | "utf-32" -- UTF32
		```
	**/
	inline public function to_lsp(range:nvim.type.vim.Range, position_encoding:nvim.type.lsp.PositionEncodingKind):nvim.type.lsp.Range {
		final range:nvim.helper.Native.LuaObject<nvim.type.vim.Range> = range;
		final position_encoding:nvim.helper.Native.LuaObject<nvim.type.lsp.PositionEncodingKind> = position_encoding;
		return __to_lsp(range, position_encoding);
	}

}