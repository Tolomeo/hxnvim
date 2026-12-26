package nvim.type;

@:structInit class TSTree {
	@:native("copy")
	private extern function __copy(self:nvim.type.TSTree):nvim.type.TSTree;

	/**
		 Returns a copy of the `TSTree`.
	**/
	inline public function copy(self:nvim.type.TSTree):nvim.type.TSTree {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSTree> = self;
		return __copy(self);
	}

	@:native("edit")
	private extern function __edit(self:nvim.type.TSTree, start_byte:Int, end_byte_old:Int, end_byte_new:Int, start_row:Int, start_col:Int, end_row_old:Int, end_col_old:Int, end_row_new:Int, end_col_new:Int):nvim.type.TSTree;

	/**
		 stylua: ignore
	**/
	inline public function edit(self:nvim.type.TSTree, start_byte:Int, end_byte_old:Int, end_byte_new:Int, start_row:Int, start_col:Int, end_row_old:Int, end_col_old:Int, end_row_new:Int, end_col_new:Int):nvim.type.TSTree {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSTree> = self;
		return __edit(self, start_byte, end_byte_old, end_byte_new, start_row, start_col, end_row_old, end_col_old, end_row_new, end_col_new);
	}

	@:native("included_ranges")
	private extern function __included_ranges(self:nvim.type.TSTree, include_bytes:Bool):lua.Table<Int, nvim.type.Range4>;

	/**
		```lua
		include_bytes:
		    | true
		```
	**/
	inline public function included_ranges(self:nvim.type.TSTree, include_bytes:Bool):lua.Table<Int, nvim.type.Range4> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSTree> = self;
		return __included_ranges(self, include_bytes);
	}

	@:native("root")
	private extern function __root(self:nvim.type.TSTree):nvim.type.TSNode;

	/**
		 Return the root node of this tree.
	**/
	inline public function root(self:nvim.type.TSTree):nvim.type.TSNode {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSTree> = self;
		return __root(self);
	}

}