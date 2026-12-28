package nvim.type;

@:structInit class TSTree {
	/**
		 Returns a copy of the `TSTree`.
	**/
	extern public function copy():nvim.type.TSTree;

	/**
		 stylua: ignore
	**/
	extern public function edit(start_byte:Int, end_byte_old:Int, end_byte_new:Int, start_row:Int, start_col:Int, end_row_old:Int, end_col_old:Int, end_row_new:Int, end_col_new:Int):nvim.type.TSTree;

	/**
		```lua
		include_bytes:
		    | true
		```
	**/
	extern public function included_ranges(include_bytes:Bool):lua.Table<Int, nvim.type.Range4>;

	/**
		 Return the root node of this tree.
	**/
	extern public function root():nvim.type.TSNode;

}