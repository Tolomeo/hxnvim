package nvim.vim.treesitter;

@:native("vim.treesitter._query_linter") extern class QueryLinter {
	static function clear(buf:Int):Dynamic;

	/**
		@*param* `buf` — Buffer to lint
		
		@*param* `opts` — Options for linting
	**/
	static function lint(buf:Int, ?opts:Null<haxe.extern.EitherType<nvim.type.QueryLinterNormalizedOpts, nvim.type.vim.treesitter.query.lint.Opts>>):Dynamic;

	/**
		```lua
		findstart:
		    | 0
		    | 1
		```
	**/
	static function omnifunc(findstart:Int, base:String):haxe.extern.EitherType<Int, lua.Table.AnyTable>;

}