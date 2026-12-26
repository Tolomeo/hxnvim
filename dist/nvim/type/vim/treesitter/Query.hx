package nvim.type.vim.treesitter;

/**
	Parsed query, see |vim.treesitter.query.parse()|
	
**/
@:structInit class Query {
	@:native("_apply_directives")
	private extern function ___apply_directives(self:nvim.type.vim.treesitter.Query, directives:lua.Table<Int, nvim.type.vim.treesitter.query.ProcessedDirective>, pattern_i:Int, captures:lua.Table<Int, lua.Table<Int, nvim.type.TSNode>>, source:haxe.extern.EitherType<String, Int>):nvim.type.vim.treesitter.query.TSMetadata;

	inline private function _apply_directives(self:nvim.type.vim.treesitter.Query, directives:Array<nvim.type.vim.treesitter.query.ProcessedDirective>, pattern_i:Int, captures:lua.Table<Int, lua.Table<Int, nvim.type.TSNode>>, source:haxe.extern.EitherType<String, Int>):nvim.type.vim.treesitter.query.TSMetadata {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.Query> = self;
		final directives:nvim.helper.Native.LuaArray<nvim.type.vim.treesitter.query.ProcessedDirective> = directives;
		return ___apply_directives(self, directives, pattern_i, captures, source);
	}

	@:native("_match_predicates")
	private extern function ___match_predicates(self:nvim.type.vim.treesitter.Query, predicates:lua.Table<Int, nvim.type.vim.treesitter.query.ProcessedPredicate>, pattern_i:Int, captures:lua.Table<Int, lua.Table<Int, nvim.type.TSNode>>, source:haxe.extern.EitherType<String, Int>):Bool;

	/**
		@*return* `whether` — the predicates match
	**/
	inline private function _match_predicates(self:nvim.type.vim.treesitter.Query, predicates:Array<nvim.type.vim.treesitter.query.ProcessedPredicate>, pattern_i:Int, captures:lua.Table<Int, lua.Table<Int, nvim.type.TSNode>>, source:haxe.extern.EitherType<String, Int>):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.Query> = self;
		final predicates:nvim.helper.Native.LuaArray<nvim.type.vim.treesitter.query.ProcessedPredicate> = predicates;
		return ___match_predicates(self, predicates, pattern_i, captures, source);
	}

	@:native("_process_patterns")
	private extern function ___process_patterns(self:nvim.type.vim.treesitter.Query):Dynamic;

	/**
		 Splits the query patterns into predicates and directives.
	**/
	inline public function _process_patterns(self:nvim.type.vim.treesitter.Query):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.Query> = self;
		return ___process_patterns(self);
	}

	extern private var _processed_patterns : lua.Table<Int, nvim.type.vim.treesitter.query.ProcessedPattern>;

	/**
		list of (unique) capture names defined in query
	**/
	extern public var captures : lua.Table<Int, String>;

	/**
		whether the query contains combined injections
	**/
	extern public var has_combined_injections : Bool;

	/**
		whether the query sets conceal_lines metadata
	**/
	extern public var has_conceal_line : Bool;

	/**
		query context (e.g. captures, predicates, directives)
	**/
	extern public var info : nvim.type.vim.treesitter.QueryInfo;

	@:native("iter_captures")
	private extern function __iter_captures(self:nvim.type.vim.treesitter.Query, node:nvim.type.TSNode, source:haxe.extern.EitherType<String, Int>, ?start_row:Int, ?end_row:Int, ?opts:lua.Table.AnyTable):(?end_line:Null<Int>, ?end_col:Null<Int>) -> nvim.helper.Multireturn<Int, nvim.type.TSNode, nvim.type.vim.treesitter.query.TSMetadata, nvim.type.TSQueryMatch, nvim.type.TSTree, nvim.helper.Nothing>;

	/**
		 Iterates over all captures from all matches in {node}.
		
		 {source} is required if the query contains predicates; then the caller
		 must ensure to use a freshly parsed tree consistent with the current
		 text of the buffer (if relevant). {start} and {stop} can be used to limit
		 matches inside a row range (this is typically used with root node
		 as the {node}, i.e., to get syntax highlight matches in the current
		 viewport). When omitted, the {start} and {stop} row values are used from the given node.
		
		 The iterator returns four values:
		 1. the numeric id identifying the capture
		 2. the captured node
		 3. metadata from any directives processing the match
		 4. the match itself
		
		 Example: how to get captures by name:
		 ```lua
		 for id, node, metadata, match in query:iter_captures(tree:root(), bufnr, first, last) do
		   local name = query.captures[id] -- name of the capture in the query
		   -- typically useful info about the node:
		   local type = node:type() -- type of the captured node
		   local row1, col1, row2, col2 = node:range() -- range of the capture
		   -- ... use the info here ...
		 end
		 ```
		
		@*param* `node` — under which the search will occur
		
		@*param* `source` — Source buffer or string to extract text from
		
		@*param* `start_row` — Starting line for the search. Defaults to `node:start()`.
		
		@*param* `end_row` — Stopping line for the search (end-inclusive, unless `stop_col` is provided). Defaults to `node:end_()`.
		
		@*param* `opts` — Optional keyword arguments:
		
		   - end_col (integer) Stopping column for the search (end-exclusive).
		   - match_limit (integer) Set the maximum number of in-progress matches (Default: 256).
		   - max_start_depth (integer) if non-zero, sets the maximum start depth
		     for each match. This is used to prevent traversing too deep into a tree.
		   - start_col (integer) Starting column for the search.
		
		@*return* — :
		
		        capture id, capture node, metadata, match, tree
	**/
	inline public function iter_captures(self:nvim.type.vim.treesitter.Query, node:nvim.type.TSNode, source:haxe.extern.EitherType<String, Int>, ?start_row:Int, ?end_row:Int, ?opts:lua.Table.AnyTable):(?end_line:Null<Int>, ?end_col:Null<Int>) -> nvim.helper.Multireturn<Int, nvim.type.TSNode, nvim.type.vim.treesitter.query.TSMetadata, nvim.type.TSQueryMatch, nvim.type.TSTree, nvim.helper.Nothing> {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.Query> = self;
		final node:nvim.helper.Native.LuaObject<nvim.type.TSNode> = node;
		final opts:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = opts;
		return __iter_captures(self, node, source, start_row, end_row, opts);
	}

	@:native("iter_matches")
	private extern function __iter_matches(self:nvim.type.vim.treesitter.Query, node:nvim.type.TSNode, source:haxe.extern.EitherType<String, Int>, ?start:Int, ?stop:Int, ?opts:lua.Table.AnyTable):() -> nvim.helper.Multireturn<Int, lua.Table<Int, lua.Table<Int, nvim.type.TSNode>>, nvim.type.vim.treesitter.query.TSMetadata, nvim.type.TSTree, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Iterates the matches of self on a given range.
		
		 Iterate over all matches within a {node}. The arguments are the same as for
		 |Query:iter_captures()| but the iterated values are different: an (1-based)
		 index of the pattern in the query, a table mapping capture indices to a list
		 of nodes, and metadata from any directives processing the match.
		
		 Example:
		
		 ```lua
		 for pattern, match, metadata in cquery:iter_matches(tree:root(), bufnr, 0, -1) do
		   for id, nodes in pairs(match) do
		     local name = query.captures[id]
		     for _, node in ipairs(nodes) do
		       -- `node` was captured by the `name` capture in the match
		
		       local node_data = metadata[id] -- Node level metadata
		       -- ... use the info here ...
		     end
		   end
		 end
		 ```
		
		
		@*param* `node` — under which the search will occur
		
		@*param* `source` — Source buffer or string to search
		
		@*param* `start` — Starting line for the search. Defaults to `node:start()`.
		
		@*param* `stop` — Stopping line for the search (end-exclusive). Defaults to `node:end_()`.
		
		@*param* `opts` — Optional keyword arguments:
		
		   - match_limit (integer) Set the maximum number of in-progress matches (Default: 256).
		   - max_start_depth (integer) if non-zero, sets the maximum start depth
		     for each match. This is used to prevent traversing too deep into a tree.
		
		@*return* — : pattern id, match, metadata, tree
	**/
	inline public function iter_matches(self:nvim.type.vim.treesitter.Query, node:nvim.type.TSNode, source:haxe.extern.EitherType<String, Int>, ?start:Int, ?stop:Int, ?opts:lua.Table.AnyTable):() -> nvim.helper.Multireturn<Int, lua.Table<Int, lua.Table<Int, nvim.type.TSNode>>, nvim.type.vim.treesitter.query.TSMetadata, nvim.type.TSTree, nvim.helper.Nothing, nvim.helper.Nothing> {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.Query> = self;
		final node:nvim.helper.Native.LuaObject<nvim.type.TSNode> = node;
		final opts:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = opts;
		return __iter_matches(self, node, source, start, stop, opts);
	}

	/**
		parser language name
	**/
	extern public var lang : String;

	@:luaDotMethod
	@:native("new")
	private extern function __new_(lang:String, ts_query:nvim.type.TSQuery):nvim.type.vim.treesitter.Query;

	/**
		See: ~vim.treesitter.query.parse~
	**/
	inline private function new_(lang:String, ts_query:nvim.type.TSQuery):nvim.type.vim.treesitter.Query {
		final ts_query:nvim.helper.Native.LuaObject<nvim.type.TSQuery> = ts_query;
		return __new_(lang, ts_query);
	}

	/**
		userdata query object
	**/
	extern public var query : nvim.type.TSQuery;

}