package nvim.vim.treesitter;

@:native("vim.treesitter.query") extern class Query {
	@:native("add_directive")
	private static function __add_directive(name:String, handler:(match:lua.Table<Int, lua.Table<Int, nvim.type.TSNode>>, pattern:Int, source:haxe.extern.EitherType<String, Int>, predicate:lua.Table<Int, Any>, metadata:nvim.type.vim.treesitter.query.TSMetadata) -> Dynamic, opts:nvim.type.vim.treesitter.query.add_predicate.Opts):Dynamic;

	/**
		 Adds a new directive to be used in queries
		
		 Handlers can set match level data by setting directly on the
		 metadata object `metadata.key = value`. Additionally, handlers
		 can set node level data by using the capture id on the
		 metadata table `metadata[capture_id].key = value`
		
		@*param* `name` — Name of the directive, without leading #
		
		@*param* `handler` — 
		
		   - match: A table mapping capture IDs to a list of captured nodes
		   - pattern: the index of the matching pattern in the query file
		   - predicate: list of strings containing the full directive being called, e.g.
		     `(node (#set! conceal "-"))` would get the predicate `{ "#set!", "conceal", "-" }`
	**/
	inline static function add_directive(name:String, handler:(match:lua.Table<Int, lua.Table<Int, nvim.type.TSNode>>, pattern:Int, source:haxe.extern.EitherType<String, Int>, predicate:lua.Table<Int, Any>, metadata:nvim.type.vim.treesitter.query.TSMetadata) -> Dynamic, opts:nvim.type.vim.treesitter.query.add_predicate.Opts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.query.add_predicate.Opts> = opts;
		return __add_directive(name, handler, opts);
	}

	@:native("add_predicate")
	private static function __add_predicate(name:String, handler:(match:lua.Table<Int, lua.Table<Int, nvim.type.TSNode>>, pattern:Int, source:haxe.extern.EitherType<String, Int>, predicate:lua.Table<Int, Any>, metadata:nvim.type.vim.treesitter.query.TSMetadata) -> Null<Bool>, ?opts:nvim.type.vim.treesitter.query.add_predicate.Opts):Dynamic;

	/**
		 Adds a new predicate to be used in queries
		
		@*param* `name` — Name of the predicate, without leading #
		
		@*param* `handler` — 
		
		   - see |vim.treesitter.query.add_directive()| for argument meanings
	**/
	inline static function add_predicate(name:String, handler:(match:lua.Table<Int, lua.Table<Int, nvim.type.TSNode>>, pattern:Int, source:haxe.extern.EitherType<String, Int>, predicate:lua.Table<Int, Any>, metadata:nvim.type.vim.treesitter.query.TSMetadata) -> Null<Bool>, ?opts:nvim.type.vim.treesitter.query.add_predicate.Opts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.query.add_predicate.Opts> = opts;
		return __add_predicate(name, handler, opts);
	}

	/**
		 Opens a live editor to query the buffer you started from.
		
		 Can also be shown with the [:EditQuery](file:///usr/local/share/nvim/runtime/lua/vim/treesitter) command. `:EditQuery <tab>` completes available
		 parsers.
		
		 If you move the cursor to a capture name ("@foo"), text matching the capture is highlighted
		 with |hl-DiagnosticVirtualTextHint| in the source buffer. The query editor is a scratch buffer,
		 use `:write` to save it. You can find example queries at `$VIMRUNTIME/queries/`.
		
		@*param* `lang` — language to open the query editor for. If omitted, inferred from the current buffer's filetype.
	**/
	static function edit(?lang:String):Dynamic;

	/**
		 Returns the runtime query {query_name} for {lang}.
		
		
	**/
	static function get(lang:String, query_name:String):Null<nvim.type.vim.treesitter.Query>;

	/**
		 Gets the list of files used to make up a query
		
		@*param* `lang` — Language to get query for
		
		@*param* `query_name` — Name of the query to load (e.g., "highlights")
		
		@*param* `is_included` — Internal parameter, most of the time left as `nil`
		
		@*return* `query_files` — List of files to load for given query and language
	**/
	static function get_files(lang:String, query_name:String, ?is_included:Bool):lua.Table<Int, String>;

	@:native("lint")
	private static function __lint(buf:Int, ?opts:nvim.type.vim.treesitter.query.lint.Opts):Dynamic;

	/**
		 Lint treesitter queries using installed parser, or clear lint errors.
		
		 Use |treesitter-parsers| in runtimepath to check the query file in {buf} for errors:
		
		   - verify that used nodes are valid identifiers in the grammar.
		   - verify that predicates and directives are valid.
		   - verify that top-level s-expressions are valid.
		
		 The found diagnostics are reported using |diagnostic-api|.
		 By default, the parser used for verification is determined by the containing folder
		 of the query file, e.g., if the path ends in `/lua/highlights.scm`, the parser for the
		 `lua` language will be used.
		
		@*param* `buf` — Buffer handle
	**/
	inline static function lint(buf:Int, ?opts:nvim.type.vim.treesitter.query.lint.Opts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.query.lint.Opts> = opts;
		return __lint(buf, opts);
	}

	/**
		 Lists the currently available directives to use in queries.
		
		@*return* — : Supported directives.
	**/
	static function list_directives():lua.Table<Int, String>;

	/**
		 Lists the currently available predicates to use in queries.
		
		@*return* — : Supported predicates.
	**/
	static function list_predicates():lua.Table<Int, String>;

	/**
		 Omnifunc for completing node names and predicates in treesitter queries.
		
		 Use via
		
		 ```lua
		 vim.bo.omnifunc = 'v:lua.vim.treesitter.query.omnifunc'
		 ```
		
		
		```lua
		findstart:
		    | 0
		    | 1
		```
	**/
	static function omnifunc(findstart:Int, base:String):haxe.extern.EitherType<Int, lua.Table.AnyTable>;

	/**
		 Parses a {query} string and returns a `Query` object (|lua-treesitter-query|), which can be used
		 to search the tree for the query patterns (via |Query:iter_captures()|, |Query:iter_matches()|),
		 or inspect/modify the query via these fields:
		   - `captures`: a list of unique capture names defined in the query (alias: `info.captures`).
		   - `info.patterns`: information about predicates.
		   - `query`: the underlying |TSQuery| which can be used to disable patterns or captures.
		
		 Example:
		 ```lua
		 local query = vim.treesitter.query.parse('vimdoc', [[
		   ; query
		   ((h1) @str
		     (#trim! @str 1 1 1 1))
		 ]])
		 local tree = vim.treesitter.get_parser():parse()[1]
		 for id, node, metadata in query:iter_captures(tree:root(), 0) do
		    -- Print the node name and source text.
		    vim.print({node:type(), vim.treesitter.get_node_text(node, vim.api.nvim_get_current_buf())})
		 end
		 ```
		
		
		
	**/
	static function parse(lang:String, query:String):nvim.type.vim.treesitter.Query;

	/**
		 Sets the runtime query named {query_name} for {lang}
		
		 This allows users to override or extend any runtime files and/or configuration
		 set by plugins.
		
		 For example, you could enable spellchecking of `C` identifiers with the
		 following code:
		 ```lua
		 vim.treesitter.query.set(
		   'c',
		   'highlights',
		   [[;inherits c
		   (identifier) @spell]]
		 )
		 ```
		
		@*param* `lang` — Language to use for the query
		
		@*param* `query_name` — Name of the query (e.g., "highlights")
		
		@*param* `text` — Query text (unparsed).
	**/
	static function set(lang:String, query_name:String, text:String):Dynamic;

}