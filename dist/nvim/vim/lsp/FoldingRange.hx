package nvim.vim.lsp;

@:native("vim.lsp._folding_range") extern class FoldingRange {
	@:native("foldclose")
	private static function __foldclose(kind:nvim.type.lsp.FoldingRangeKind, ?winid:Int):Dynamic;

	/**
		```lua
		-- A set of predefined range kinds.
		kind:
		    | "comment" -- Comment
		    | "imports" -- Imports
		    | "region" -- Region
		```
	**/
	inline static function foldclose(kind:nvim.type.lsp.FoldingRangeKind, ?winid:Int):Dynamic {
		final kind:nvim.helper.Native.LuaObject<nvim.type.lsp.FoldingRangeKind> = kind;
		return __foldclose(kind, winid);
	}

	static function foldexpr(?lnum:Int):String;

	static function foldtext():String;

}