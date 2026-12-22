package nvim.vim.treesitter;

@:native("vim.treesitter._select") extern class Select {
	static function select_child(count:Int):Dynamic;

	static function select_grow_next(count:Int):Dynamic;

	static function select_grow_prev(count:Int):Dynamic;

	static function select_next(count:Int):Dynamic;

	static function select_parent(count:Int):Dynamic;

	static function select_prev(count:Int):Dynamic;

}