package nvim.type;

/**
	 Reference to an object held by the treesitter library that is used as a
	 component of the |vim.treesitter.Query| for language feature support.
	 See |treesitter-query| for more about queries or |vim.treesitter.query.parse()|
	 for an example of how to obtain a query object.
	
**/
@:structInit class TSQuery {
	@:native("disable_capture")
	private extern function __disable_capture(self:nvim.type.TSQuery, capture_name:String):Dynamic;

	/**
		 Disable a specific capture in this query; once disabled the capture cannot be re-enabled.
		 {capture_name} should not include a leading "@".
		
		 Example: To disable the `@variable.parameter` capture from the vimdoc highlights query:
		 ```lua
		 local query = vim.treesitter.query.get('vimdoc', 'highlights')
		 query.query:disable_capture("variable.parameter")
		 vim.treesitter.get_parser():parse()
		 ```
	**/
	inline public function disable_capture(self:nvim.type.TSQuery, capture_name:String):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSQuery> = self;
		return __disable_capture(self, capture_name);
	}

	@:native("disable_pattern")
	private extern function __disable_pattern(self:nvim.type.TSQuery, pattern_index:Int):Dynamic;

	/**
		 Disable a specific pattern in this query; once disabled the pattern cannot be re-enabled.
		 The {pattern_index} for a particular match can be obtained with |:Inspect!|, or by reading
		 the source of the query (i.e. from |vim.treesitter.query.get_files()|).
		
		 Example: To disable `|` links in vimdoc but keep other `@markup.link`s highlighted:
		 ```lua
		 local link_pattern = 9 -- from :Inspect!
		 local query = vim.treesitter.query.get('vimdoc', 'highlights')
		 query.query:disable_pattern(link_pattern)
		 local tree = vim.treesitter.get_parser():parse()[1]
		 ```
	**/
	inline public function disable_pattern(self:nvim.type.TSQuery, pattern_index:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSQuery> = self;
		return __disable_pattern(self, pattern_index);
	}

	@:native("inspect")
	private extern function __inspect(self:nvim.type.TSQuery):nvim.type.TSQueryInfo;

	/**
		 Get information about the query's patterns and captures.
	**/
	inline public function inspect(self:nvim.type.TSQuery):nvim.type.TSQueryInfo {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSQuery> = self;
		return __inspect(self);
	}

}