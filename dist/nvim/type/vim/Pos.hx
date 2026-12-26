package nvim.type.vim;

/**
	 Represents a well-defined position.
	
	 A |vim.Pos| object contains the {row} and {col} coordinates of a position.
	 To create a new |vim.Pos| object, call `vim.pos()`.
	
	 Example:
	 ```lua
	 local pos1 = vim.pos(0, 3, 5)
	 local pos2 = vim.pos(0, 4, 0)
	
	 -- Operators are overloaded for comparing two `vim.Pos` objects.
	 if pos1 < pos2 then
	   print("pos1 comes before pos2")
	 end
	
	 if pos1 ~= pos2 then
	   print("pos1 and pos2 are different positions")
	 end
	 ```
	
	 It may include optional fields that enable additional capabilities,
	 such as format conversions.
	
**/
@:structInit class Pos {
	/**
		underlying representation of row
	**/
	extern private var 1 : Int;

	/**
		underlying representation of col
	**/
	extern private var 2 : Int;

	/**
		underlying representation of buf
	**/
	extern private var 3 : Int;

	@:luaDotMethod
	extern private function __eq(___:haxe.Rest<Dynamic>):Bool;

	@:luaDotMethod
	extern private function __le(___:haxe.Rest<Dynamic>):Bool;

	@:luaDotMethod
	extern private function __lt(___:haxe.Rest<Dynamic>):Bool;

	/**
		buffer handle.
	**/
	extern public var buf : Int;

	/**
		0-based byte index.
	**/
	extern public var col : Int;

	@:native("cursor")
	@:luaDotMethod
	private extern function __cursor(buf:Int, pos:lua.Table.AnyTable):nvim.type.vim.Pos;

	/**
		 Creates a new |vim.Pos| from cursor position (see |api-indexing|).
	**/
	inline public function cursor(buf:Int, pos:lua.Table.AnyTable):nvim.type.vim.Pos {
		final pos:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = pos;
		return __cursor(buf, pos);
	}

	/**
		 Creates a new |vim.Pos| from extmark position (see |api-indexing|).
	**/
	@:luaDotMethod
	extern public function extmark(buf:Int, row:Int, col:Int):nvim.type.vim.Pos;

	@:native("lsp")
	@:luaDotMethod
	private extern function __lsp(buf:Int, pos:nvim.type.lsp.Position, position_encoding:nvim.type.lsp.PositionEncodingKind):nvim.type.vim.Pos;

	/**
		 Creates a new |vim.Pos| from `lsp.Position`.
		
		 Example:
		 ```lua
		 local lsp_pos = {
		   line = 3,
		   character = 5
		 }
		
		 local pos = vim.pos.lsp(0, lsp_pos, 'utf-16')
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
	inline public function lsp(buf:Int, pos:nvim.type.lsp.Position, position_encoding:nvim.type.lsp.PositionEncodingKind):nvim.type.vim.Pos {
		final pos:nvim.helper.Native.LuaObject<nvim.type.lsp.Position> = pos;
		final position_encoding:nvim.helper.Native.LuaObject<nvim.type.lsp.PositionEncodingKind> = position_encoding;
		return __lsp(buf, pos, position_encoding);
	}

	@:luaDotMethod
	@:native("new")
	extern private function new_(buf:Int, row:Int, col:Int):nvim.type.vim.Pos;

	/**
		 Creates a new |vim.Pos| from buffer offset.
	**/
	@:luaDotMethod
	extern public function offset(buf:Int, offset:Int):nvim.type.vim.Pos;

	/**
		0-based byte index.
	**/
	extern public var row : Int;

	@:native("to_cursor")
	@:luaDotMethod
	private extern function __to_cursor(pos:nvim.type.vim.Pos):nvim.helper.Multireturn<Int, Int, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Converts |vim.Pos| to cursor position (see |api-indexing|).
	**/
	inline public function to_cursor(pos:nvim.type.vim.Pos):nvim.helper.Multireturn.Return2<Int, Int> {
		final pos:nvim.helper.Native.LuaObject<nvim.type.vim.Pos> = pos;
		return __to_cursor(pos);
	}

	@:native("to_extmark")
	@:luaDotMethod
	private extern function __to_extmark(pos:nvim.type.vim.Pos):nvim.helper.Multireturn<Int, Int, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Converts |vim.Pos| to extmark position (see |api-indexing|).
	**/
	inline public function to_extmark(pos:nvim.type.vim.Pos):nvim.helper.Multireturn.Return2<Int, Int> {
		final pos:nvim.helper.Native.LuaObject<nvim.type.vim.Pos> = pos;
		return __to_extmark(pos);
	}

	@:native("to_lsp")
	@:luaDotMethod
	private extern function __to_lsp(pos:nvim.type.vim.Pos, position_encoding:nvim.type.lsp.PositionEncodingKind):nvim.type.lsp.Position;

	/**
		 Converts |vim.Pos| to `lsp.Position`.
		
		 Example:
		 ```lua
		 local pos = vim.pos(0, 3, 5)
		
		 -- Convert to LSP position, you can call it in a method style.
		 local lsp_pos = pos:to_lsp('utf-16')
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
	inline public function to_lsp(pos:nvim.type.vim.Pos, position_encoding:nvim.type.lsp.PositionEncodingKind):nvim.type.lsp.Position {
		final pos:nvim.helper.Native.LuaObject<nvim.type.vim.Pos> = pos;
		final position_encoding:nvim.helper.Native.LuaObject<nvim.type.lsp.PositionEncodingKind> = position_encoding;
		return __to_lsp(pos, position_encoding);
	}

	@:native("to_offset")
	@:luaDotMethod
	private extern function __to_offset(pos:nvim.type.vim.Pos):Int;

	/**
		 Converts |vim.Pos| to buffer offset.
	**/
	inline public function to_offset(pos:nvim.type.vim.Pos):Int {
		final pos:nvim.helper.Native.LuaObject<nvim.type.vim.Pos> = pos;
		return __to_offset(pos);
	}

}