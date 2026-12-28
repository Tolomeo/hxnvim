package nvim.type.vim.treesitter;

@:structInit class LanguageTree {
	extern private function _add_injections(injections_by_lang:lua.Table<String, lua.Table<Int, lua.Table<Int, nvim.type.Range6>>>):Dynamic;

	/**
		 Run an asynchronous parse, calling {on_parse} when complete.
		
		@*return* `trees` — the list of parsed trees, if parsing completed synchronously
	**/
	extern private function _async_parse(?range:haxe.extern.EitherType<Bool, nvim.type.Range>, on_parse:(?err:String, ?trees:lua.Table<Int, nvim.type.TSTree>) -> Dynamic):Null<lua.Table<Int, nvim.type.TSTree>>;

	/**
		Callback handlers
	**/
	extern private var _callbacks : lua.Table<nvim.type.TSCallbackName, lua.Table<Int, haxe.Constraints.Function>>;

	/**
		Callback handlers (recursive)
	**/
	extern private var _callbacks_rec : lua.Table<nvim.type.TSCallbackName, lua.Table<Int, haxe.Constraints.Function>>;

	/**
		Table of callback queues, keyed by each region for which the callbacks should be run
	**/
	extern private var _cb_queues : lua.Table<String, lua.Table<Int, (?err:String, ?trees:lua.Table<Int, nvim.type.TSTree>) -> Dynamic>>;

	/**
		Injected languages
	**/
	extern private var _children : lua.Table<String, nvim.type.vim.treesitter.LanguageTree>;

	@:native("_do_callback")
	private extern function ___do_callback(cb_name:nvim.type.TSCallbackName, ___:haxe.Rest<Dynamic>):Dynamic;

	/**
		```lua
		cb_name:
		    | 'changedtree'
		    | 'bytes'
		    | 'detach'
		    | 'child_added'
		    | 'child_removed'
		```
	**/
	inline private function _do_callback(cb_name:nvim.type.TSCallbackName, ___:haxe.Rest<Dynamic>):Dynamic {
		final cb_name:nvim.helper.Native.LuaObject<nvim.type.TSCallbackName> = cb_name;
		return ___do_callback(cb_name, ...___);
	}

	extern private function _edit(start_byte:Any, end_byte_old:Any, end_byte_new:Any, start_row:Any, start_col:Any, end_row_old:Any, end_col_old:Any, end_row_new:Any, end_col_new:Any):Dynamic;

	@:native("_get_injection")
	private extern function ___get_injection(match:lua.Table<Int, lua.Table<Int, nvim.type.TSNode>>, metadata:nvim.type.vim.treesitter.query.TSMetadata):nvim.helper.Multireturn<Null<String>, Bool, lua.Table<Int, nvim.type.Range6>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Extract injections according to:
		 https://tree-sitter.github.io/tree-sitter/3-syntax-highlighting.html#language-injection
	**/
	inline private function _get_injection(match:lua.Table<Int, lua.Table<Int, nvim.type.TSNode>>, metadata:nvim.type.vim.treesitter.query.TSMetadata):nvim.helper.Multireturn.Return3<Null<String>, Bool, lua.Table<Int, nvim.type.Range6>> {
		final metadata:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.query.TSMetadata> = metadata;
		return ___get_injection(match, metadata);
	}

	@:native("_get_injections")
	private extern function ___get_injections(range:haxe.extern.EitherType<nvim.type.Range, haxe.extern.EitherType<lua.Table<Int, nvim.type.Range>, Bool>>, thread_state:nvim.type.ParserThreadState):lua.Table<String, lua.Table<Int, lua.Table<Int, nvim.type.Range6>>>;

	/**
		 Gets language injection regions by language.
		
		 This is where most of the injection processing occurs.
		
		 TODO: Allow for an offset predicate to tailor the injection range
		       instead of using the entire nodes range.
		
		```lua
		range:
		    | true
		```
	**/
	inline private function _get_injections(range:haxe.extern.EitherType<nvim.type.Range, haxe.extern.EitherType<lua.Table<Int, nvim.type.Range>, Bool>>, thread_state:nvim.type.ParserThreadState):lua.Table<String, lua.Table<Int, lua.Table<Int, nvim.type.Range6>>> {
		final thread_state:nvim.helper.Native.LuaObject<nvim.type.ParserThreadState> = thread_state;
		return ___get_injections(range, thread_state);
	}

	/**
		Queries defining injected languages
	**/
	extern private var _injection_query : nvim.type.vim.treesitter.Query;

	/**
		Whether the entire tree (excluding children) is valid.
	**/
	extern private var _is_entirely_valid : Bool;

	/**
		Iterate through all the regions. fn returns a boolean to indicate if the
		region is valid or not.
	**/
	extern private function _iter_regions(fn:(index:Int, region:lua.Table<Int, nvim.type.Range6>) -> Bool):Dynamic;

	/**
		Language name
	**/
	extern private var _lang : String;

	extern private function _log(___:haxe.Rest<Any>):Dynamic;

	/**
		
		
		
		[View documents](command:extension.lua.doc?["en-us/51/manual.html/pdf-file"])
		
	**/
	extern private var _logfile : Null<nvim.type.File*>;

	extern private var _logger : Null<(logtype:String, msg:String) -> Dynamic>;

	/**
		The total number of regions. Since _regions can have holes, we cannot simply read this value from #_regions.
	**/
	extern private var _num_regions : Int;

	/**
		Number of valid regions
	**/
	extern private var _num_valid_regions : Int;

	extern public function _on_bytes(buf:Int, changed_tick:Int, start_row:Int, start_col:Int, start_byte:Int, old_row:Int, old_col:Int, old_byte:Int, new_row:Int, new_col:Int, new_byte:Int):Dynamic;

	extern public function _on_detach(___:haxe.Rest<Dynamic>):Dynamic;

	extern public function _on_reload():Dynamic;

	/**
		Options
	**/
	extern private var _opts : lua.Table.AnyTable;

	/**
		Parent LanguageTree
	**/
	extern private var _parent : Null<nvim.type.vim.treesitter.LanguageTree>;

	@:native("_parse")
	private extern function ___parse(?range:haxe.extern.EitherType<Bool, haxe.extern.EitherType<nvim.type.Range, lua.Table<Int, nvim.type.Range>>>, thread_state:nvim.type.ParserThreadState):nvim.helper.Multireturn<lua.Table<Int, nvim.type.TSTree>, Bool, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	inline private function _parse(?range:haxe.extern.EitherType<Bool, haxe.extern.EitherType<nvim.type.Range, lua.Table<Int, nvim.type.Range>>>, thread_state:nvim.type.ParserThreadState):nvim.helper.Multireturn.Return2<lua.Table<Int, nvim.type.TSTree>, Bool> {
		final thread_state:nvim.helper.Native.LuaObject<nvim.type.ParserThreadState> = thread_state;
		return ___parse(range, thread_state);
	}

	@:native("_parse_regions")
	private extern function ___parse_regions(?range:haxe.extern.EitherType<Bool, haxe.extern.EitherType<nvim.type.Range, lua.Table<Int, nvim.type.Range>>>, thread_state:nvim.type.ParserThreadState):nvim.helper.Multireturn<lua.Table<Int, nvim.type.Range6>, Int, Float, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	inline private function _parse_regions(?range:haxe.extern.EitherType<Bool, haxe.extern.EitherType<nvim.type.Range, lua.Table<Int, nvim.type.Range>>>, thread_state:nvim.type.ParserThreadState):nvim.helper.Multireturn.Return3<lua.Table<Int, nvim.type.Range6>, Int, Float> {
		final thread_state:nvim.helper.Native.LuaObject<nvim.type.ParserThreadState> = thread_state;
		return ___parse_regions(range, thread_state);
	}

	/**
		Parser for language
	**/
	extern private var _parser : nvim.type.TSParser;

	/**
		Range for which injections have been processed
	**/
	extern private var _processed_injection_region : Null<lua.Table<Int, nvim.type.Range>>;

	extern private function _push_async_callback(?range:haxe.extern.EitherType<Bool, nvim.type.Range>, callback:(?err:String, ?trees:lua.Table<Int, nvim.type.TSTree>) -> Dynamic):Dynamic;

	/**
		Table of regions for which the tree is currently running an async parse
	**/
	extern private var _ranges_being_parsed : lua.Table<String, Bool>;

	extern private var _regions : Null<lua.Table<Int, lua.Table<Int, nvim.type.Range6>>>;

	extern private function _run_async_callbacks(?range:haxe.extern.EitherType<Bool, nvim.type.Range>, ?err:String, ?trees:lua.Table<Int, nvim.type.TSTree>):Dynamic;

	extern private function _set_logger():Dynamic;

	/**
		Buffer or string to parse
	**/
	extern private var _source : haxe.extern.EitherType<String, Int>;

	@:native("_subtract_time")
	private extern function ___subtract_time(thread_state:nvim.type.ParserThreadState, time:Int):Dynamic;

	inline public function _subtract_time(thread_state:nvim.type.ParserThreadState, time:Int):Dynamic {
		final thread_state:nvim.helper.Native.LuaObject<nvim.type.ParserThreadState> = thread_state;
		return ___subtract_time(thread_state, time);
	}

	/**
		Reference to parsed tree (one for each language).
	**/
	extern private var _trees : lua.Table<Int, nvim.type.TSTree>;

	/**
		Set of valid region IDs.
	**/
	extern private var _valid_regions : lua.Table<Int, Bool>;

	/**
		 Adds a child language to this |LanguageTree|.
		
		 If the language already exists as a child, it will first be removed.
		
		@*param* `lang` — Language to add.
	**/
	extern private function add_child(lang:String):nvim.type.vim.treesitter.LanguageTree;

	/**
		 Returns a map of language to child tree.
	**/
	extern public function children():lua.Table<String, nvim.type.vim.treesitter.LanguageTree>;

	@:native("contains")
	private extern function __contains(range:nvim.type.Range4):Bool;

	/**
		 Determines whether {range} is contained in the |LanguageTree|.
	**/
	inline public function contains(range:nvim.type.Range4):Bool {
		final range:nvim.helper.Native.LuaObject<nvim.type.Range4> = range;
		return __contains(range);
	}

	/**
		 Destroys this |LanguageTree| and all its children.
		
		 Any cleanup logic should be performed here.
		
		 Note: This DOES NOT remove this tree from a parent. Instead,
		 `remove_child` must be called on the parent to remove it.
	**/
	extern public function destroy():Dynamic;

	/**
		 Invokes the callback for each |LanguageTree| recursively.
		
		 Note: This includes the invoking tree's child trees as well.
	**/
	extern public function for_each_tree(fn:(tree:nvim.type.TSTree, ltree:nvim.type.vim.treesitter.LanguageTree) -> Dynamic):Dynamic;

	/**
		Gets the set of included regions managed by this LanguageTree. This can be different from the
		regions set by injection query, because a partial |LanguageTree:parse()| drops the regions
		outside the requested range.
		Each list represents a range in the form of
		{ {start_row}, {start_col}, {start_bytes}, {end_row}, {end_col}, {end_bytes} }.
	**/
	extern public function included_regions():lua.Table<Int, lua.Table<Int, nvim.type.Range6>>;

	/**
		 Invalidates this parser and its children.
		
		 Should only be called when the tracked state of the LanguageTree is not valid against the parse
		 tree in treesitter. Doesn't clear filesystem cache. Called often, so needs to be fast.
	**/
	extern public function invalidate(?reload:Null<Bool>):Dynamic;

	/**
		 Returns whether this LanguageTree is valid, i.e., |LanguageTree:trees()| reflects the latest
		 state of the source. If invalid, user should call |LanguageTree:parse()|.
		
		@*param* `exclude_children` — whether to ignore the validity of children (default `false`)
		
		@*param* `range` — range (or list of ranges, sorted by starting point in ascending order) to check for validity
	**/
	extern public function is_valid(?exclude_children:Bool, ?range:haxe.extern.EitherType<nvim.type.Range, lua.Table<Int, nvim.type.Range>>):Bool;

	/**
		 Gets the language of this tree node.
	**/
	extern public function lang():String;

	@:native("language_for_range")
	private extern function __language_for_range(range:nvim.type.Range4):nvim.type.vim.treesitter.LanguageTree;

	/**
		 Gets the appropriate language that contains {range}.
		
		@*return* `tree` — Managing {range}
	**/
	inline public function language_for_range(range:nvim.type.Range4):nvim.type.vim.treesitter.LanguageTree {
		final range:nvim.helper.Native.LuaObject<nvim.type.Range4> = range;
		return __language_for_range(range);
	}

	@:native("named_node_for_range")
	private extern function __named_node_for_range(range:nvim.type.Range4, ?opts:nvim.type.vim.treesitter.languagetree.tree_for_range.Opts):Null<nvim.type.TSNode>;

	/**
		 Gets the smallest named node that contains {range}.
	**/
	inline public function named_node_for_range(range:nvim.type.Range4, ?opts:nvim.type.vim.treesitter.languagetree.tree_for_range.Opts):Null<nvim.type.TSNode> {
		final range:nvim.helper.Native.LuaObject<nvim.type.Range4> = range;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.languagetree.tree_for_range.Opts> = opts;
		return __named_node_for_range(range, opts);
	}

	@:luaDotMethod
	@:native("new")
	private extern function __new_(source:haxe.extern.EitherType<String, Int>, lang:String, ?opts:nvim.type.vim.treesitter.languagetree.new_.Opts):nvim.type.vim.treesitter.LanguageTree;

	/**
		 @nodoc
		
		 LanguageTree contains a tree of parsers: the root treesitter parser for {lang} and any
		 "injected" language parsers, which themselves may inject other languages, recursively.
		
		@*param* `source` — Buffer or text string to parse
		
		@*param* `lang` — Root language of this tree
		
		@*return* `parser` — object
	**/
	inline public function new_(source:haxe.extern.EitherType<String, Int>, lang:String, ?opts:nvim.type.vim.treesitter.languagetree.new_.Opts):nvim.type.vim.treesitter.LanguageTree {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.languagetree.new_.Opts> = opts;
		return __new_(source, lang, opts);
	}

	@:native("node_for_range")
	private extern function __node_for_range(range:nvim.type.Range4, ?opts:nvim.type.vim.treesitter.languagetree.tree_for_range.Opts):Null<nvim.type.TSNode>;

	/**
		 Gets the smallest node that contains {range}.
	**/
	inline public function node_for_range(range:nvim.type.Range4, ?opts:nvim.type.vim.treesitter.languagetree.tree_for_range.Opts):Null<nvim.type.TSNode> {
		final range:nvim.helper.Native.LuaObject<nvim.type.Range4> = range;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.languagetree.tree_for_range.Opts> = opts;
		return __node_for_range(range, opts);
	}

	/**
		Returns the parent tree. `nil` for the root tree.
	**/
	extern public function parent():Null<nvim.type.vim.treesitter.LanguageTree>;

	/**
		 Recursively parse all regions in the language tree using |treesitter-parsers|
		 for the corresponding languages and run injection queries on the parsed trees
		 to determine whether child trees should be created and parsed.
		
		 Any region with empty range (`{}`, typically only the root tree) is always parsed;
		 otherwise (typically injections) only if it intersects {range} (or if {range} is `true`).
		
		@*param* `range` — : Parse this range (or list of ranges, sorted by starting
		
		     point in ascending order) in the parser's source.
		     Set to `true` to run a complete parse of the source (Note: Can be slow!)
		     Set to `false|nil` to only parse regions with empty ranges (typically
		     only the root tree without injections).
		
		@*param* `on_parse` — Function invoked when parsing completes.
		
		     When provided and `vim.g._ts_force_sync_parsing` is not set, parsing will run
		     asynchronously. The first argument to the function is a string representing the error type,
		     in case of a failure (currently only possible for timeouts). The second argument is the list
		     of trees returned by the parse (upon success), or `nil` if the parse timed out (determined
		     by 'redrawtime').
		
		     If parsing was still able to finish synchronously (within 3ms), `parse()` returns the list
		     of trees. Otherwise, it returns `nil`.
	**/
	extern public function parse(?range:haxe.extern.EitherType<Bool, haxe.extern.EitherType<nvim.type.Range, lua.Table<Int, nvim.type.Range>>>, ?on_parse:(?err:String, ?trees:lua.Table<Int, nvim.type.TSTree>) -> Dynamic):Null<lua.Table<Int, nvim.type.TSTree>>;

	/**
		 Registers callbacks for the [LanguageTree].
		
		@*param* `cbs` — An [nvim_buf_attach()]-like table argument with the following handlers:
		
		           - `on_bytes` : see [nvim_buf_attach()].
		           - `on_changedtree` : a callback that will be called every time the tree has syntactical changes.
		              It will be passed two arguments: a table of the ranges (as node ranges) that
		              changed and the changed tree.
		           - `on_child_added` : emitted when a child is added to the tree.
		           - `on_child_removed` : emitted when a child is removed from the tree.
		           - `on_detach` : emitted when the buffer is detached, see [nvim_buf_detach_event].
		              Takes one argument, the number of the buffer.
		
		@*param* `recursive` — Apply callbacks recursively for all children. Any new children will
		
		                           also inherit the callbacks.
	**/
	extern public function register_cbs(cbs:lua.Table<nvim.type.TSCallbackNameOn, haxe.Constraints.Function>, ?recursive:Bool):Dynamic;

	/**
		 Removes a child language from this |LanguageTree|.
		
		@*param* `lang` — Language to remove.
	**/
	extern private function remove_child(lang:String):Dynamic;

	@:native("set_included_regions")
	private extern function __set_included_regions(new_regions:lua.Table<Int, lua.Table<Int, haxe.extern.EitherType<nvim.type.Range4, haxe.extern.EitherType<nvim.type.Range6, nvim.type.TSNode>>>>):Dynamic;

	/**
		 Sets the included regions that should be parsed by this |LanguageTree|.
		 A region is a set of nodes and/or ranges that will be parsed in the same context.
		
		 For example, `{ { node1 }, { node2} }` contains two separate regions.
		 They will be parsed by the parser in two different contexts, thus resulting
		 in two separate trees.
		
		 On the other hand, `{ { node1, node2 } }` is a single region consisting of
		 two nodes. This will be parsed by the parser in a single context, thus resulting
		 in a single tree.
		
		 This allows for embedded languages to be parsed together across different
		 nodes, which is useful for templating languages like ERB and EJS.
		
		@*param* `new_regions` — List of regions this tree should manage and parse.
	**/
	inline private function set_included_regions(new_regions:Array<lua.Table<Int, haxe.extern.EitherType<nvim.type.Range4, haxe.extern.EitherType<nvim.type.Range6, nvim.type.TSNode>>>>):Dynamic {
		final new_regions:nvim.helper.Native.LuaArray<lua.Table<Int, haxe.extern.EitherType<nvim.type.Range4, haxe.extern.EitherType<nvim.type.Range6, nvim.type.TSNode>>>> = new_regions;
		return __set_included_regions(new_regions);
	}

	/**
		 Returns the source content of the language tree (bufnr or string).
	**/
	extern public function source():haxe.extern.EitherType<String, Int>;

	@:native("tree_for_range")
	private extern function __tree_for_range(range:nvim.type.Range4, ?opts:nvim.type.vim.treesitter.languagetree.tree_for_range.Opts):Null<nvim.type.TSTree>;

	/**
		 Gets the tree that contains {range}.
	**/
	inline public function tree_for_range(range:nvim.type.Range4, ?opts:nvim.type.vim.treesitter.languagetree.tree_for_range.Opts):Null<nvim.type.TSTree> {
		final range:nvim.helper.Native.LuaObject<nvim.type.Range4> = range;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.languagetree.tree_for_range.Opts> = opts;
		return __tree_for_range(range, opts);
	}

	/**
		 Returns all trees of the regions parsed by this parser.
		 Does not include child languages.
		 The result is list-like if
		 * this LanguageTree is the root, in which case the result is empty or a singleton list; or
		 * the root LanguageTree is fully parsed.
	**/
	extern public function trees():lua.Table<Int, nvim.type.TSTree>;

}