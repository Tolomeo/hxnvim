package nvim.vim;

@:native("vim.glob") extern class Glob {
	/**
		 Parses a raw glob into an |lua-lpeg| pattern.
		
		@*param* `pattern` — The raw glob pattern
		
		@*return* — An |lua-lpeg| representation of the pattern
	**/
	static function to_lpeg(pattern:String):nvim.type.vim.lpeg.Pattern;

}