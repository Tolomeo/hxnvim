package nvim.vim;

@:native("vim.treesitter") extern class Treesitter {
	/**
		 Creates a new parser
		
		 It is not recommended to use this; use |get_parser()| instead.
		
		@*param* `buf` — Buffer the parser will be tied to (0 for current buffer)
		
		@*param* `lang` — Language of the parser
		
		@*param* `opts` — Options to pass to the created language tree
		
		
		@*return* `object` — to use for parsing
	**/
	static function _create_parser(buf:Int, lang:String, ?opts:Null<lua.Table.AnyTable>):nvim.type.vim.treesitter.LanguageTree;

	static var _fold : nvim.vim.treesitter.Fold;

	static var _query_linter : nvim.vim.treesitter.QueryLinter;

	static var _range : nvim.vim.treesitter.Range;

	static var _select : nvim.vim.treesitter.Select;

	static var dev : nvim.vim.treesitter.Dev;

	/**
		 Returns the fold level for {lnum} in the current buffer. Can be set directly to 'foldexpr':
		
		 ```lua
		 vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
		 ```
		
		@*param* `lnum` — Line number to calculate fold level for
	**/
	static function foldexpr(?lnum:Null<Int>):String;

	/**
		 Returns a list of highlight capture names under the cursor
		
		@*param* `win` — |window-ID| or 0 for current window (default)
		
		
		@*return* `List` — of capture names
	**/
	static function get_captures_at_cursor(?win:Null<Int>):lua.Table<Int, String>;

	/**
		 Returns a list of highlight captures at the given position
		
		 Each capture is represented by a table containing the capture name as a string, the capture's
		 language, a table of metadata (`priority`, `conceal`, ...; empty if none are defined), the id
		 of the capture, and the (0-indexed) id of the matched pattern in the query.
		
		@*param* `buf` — Buffer number (0 for current buffer)
		
		@*param* `row` — Position row
		
		@*param* `col` — Position column
	**/
	static function get_captures_at_pos(buf:Int, row:Int, col:Int):lua.Table<Int, { var capture : String; var lang : String; var metadata : nvim.type.vim.treesitter.query.TSMetadata; var id : Int; var pattern_id : Int; }>;

	@:native("get_node")
	private static function __get_node(?opts:nvim.type.vim.treesitter.get_node.Opts):Null<nvim.type.TSNode>;

	/**
		 Returns the smallest named node at the given position
		
		 NOTE: Calling this on an unparsed tree can yield an invalid node.
		 If the tree is not known to be parsed by, e.g., an active highlighter,
		 parse the tree first via
		
		 ```lua
		 vim.treesitter.get_parser(bufnr):parse(range)
		 ```
		
		
		@*return* `Node` — at the given position
	**/
	inline static function get_node(?opts:nvim.type.vim.treesitter.get_node.Opts):Null<nvim.type.TSNode> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.get_node.Opts> = opts;
		return __get_node(opts);
	}

	@:native("get_node_range")
	private static function __get_node_range(node_or_range:haxe.extern.EitherType<nvim.type.Range4, nvim.type.TSNode>):nvim.helper.Multireturn<Int, Int, Int, Int, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns the node's range or an unpacked range table
		
		@*param* `node_or_range` — Node or table of positions
		
		
		@*return* `start_row`
		
		@*return* `start_col` — (byte offset)
		
		@*return* `end_row`
		
		@*return* `end_col` — (byte offset)
	**/
	inline static function get_node_range(node_or_range:haxe.extern.EitherType<nvim.type.Range4, nvim.type.TSNode>):nvim.helper.Multireturn.Return4<Int, Int, Int, Int> {
		return __get_node_range(node_or_range);
	}

	@:native("get_node_text")
	private static function __get_node_text(node:nvim.type.TSNode, source:haxe.extern.EitherType<String, Int>, ?opts:Null<lua.Table.AnyTable>):String;

	/**
		 Gets the text corresponding to a given node
		
		@*param* `source` — Buffer or string from which the {node} is extracted
		
		@*param* `opts` — Optional parameters.
		
		          - metadata (table) Metadata of a specific capture. This would be
		            set to `metadata[capture_id]` when using |vim.treesitter.query.add_directive()|.
	**/
	inline static function get_node_text(node:nvim.type.TSNode, source:haxe.extern.EitherType<String, Int>, ?opts:Null<lua.Table.AnyTable>):String {
		final node:nvim.helper.Native.LuaObject<nvim.type.TSNode> = node;
		return __get_node_text(node, source, opts);
	}

	@:native("get_parser")
	private static function __get_parser(?buf:Null<Int>, ?lang:Null<String>, ?opts:Null<lua.Table.AnyTable>):nvim.helper.Multireturn<Null<nvim.type.vim.treesitter.LanguageTree>, Null<String>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns the parser for a specific buffer and attaches it to the buffer
		
		 If needed, this will create the parser.
		
		 If no parser can be created, nil (and an error message) is returned.
		
		@*param* `buf` — (default: current buffer) Buffer the parser should be tied to
		
		@*param* `lang` — (default: from 'filetype') Language of this parser
		
		@*param* `opts` — Options to pass to the created language tree
		
		
		@*return* `object` — to use for parsing
		
		@*return* `error` — message, if applicable
	**/
	inline static function get_parser(?buf:Null<Int>, ?lang:Null<String>, ?opts:Null<lua.Table.AnyTable>):nvim.helper.Multireturn.Return2<Null<nvim.type.vim.treesitter.LanguageTree>, Null<String>> {
		return __get_parser(buf, lang, opts);
	}

	@:native("get_range")
	private static function __get_range(node:nvim.type.TSNode, ?source:Null<haxe.extern.EitherType<String, Int>>, ?metadata:Null<nvim.type.vim.treesitter.query.TSMetadata>):nvim.type.Range6;

	/**
		Get the range of a |TSNode|. Can also supply {source} and {metadata}
		to get the range with directives applied.
		
		@*param* `source` — Buffer or string from which the {node} is extracted
	**/
	inline static function get_range(node:nvim.type.TSNode, ?source:Null<haxe.extern.EitherType<String, Int>>, ?metadata:Null<nvim.type.vim.treesitter.query.TSMetadata>):nvim.type.Range6 {
		final node:nvim.helper.Native.LuaObject<nvim.type.TSNode> = node;
		return __get_range(node, source, metadata);
	}

	/**
		 Returns a string parser
		
		@*param* `str` — Text to parse
		
		@*param* `lang` — Language of this string
		
		@*param* `opts` — Options to pass to the created language tree
		
		
		@*return* `object` — to use for parsing
	**/
	static function get_string_parser(str:String, lang:String, ?opts:Null<lua.Table.AnyTable>):nvim.type.vim.treesitter.LanguageTree;

	static var highlighter : nvim.type.vim.treesitter.Highlighter;

	/**
		 Open a window that displays a textual representation of the nodes in the language tree.
		
		 While in the window, press "a" to toggle display of anonymous nodes, "I" to toggle the
		 display of the source language of each node, "o" to toggle the query editor, and press
		 [<Enter>] to jump to the node under the cursor in the source buffer. Folding also works
		 (try |zo|, |zc|, etc.).
		
		 Can also be shown with `:InspectTree`. [:InspectTree](file:///usr/local/share/nvim/runtime/lua/vim)
		
		@*param* `opts` — Optional options table with the following possible keys:
		
		                      - bufnr (integer|nil): Buffer to draw the tree into. If omitted, a new
		                        buffer is created.
		                      - command (string|nil): Vimscript command to create the window. Default
		                        value is "60vnew". Only used when {winid} is nil.
		                      - lang (string|nil): The language of the source buffer. If omitted, detect
		                        from the filetype of the source buffer.
		                      - title (string|fun(bufnr:integer):string|nil): Title of the window. If a
		                        function, it accepts the buffer number of the source buffer as its only
		                        argument and should return a string.
		                      - winid (integer|nil): Window id to display the tree buffer in. If omitted,
		                        a new window is created with {command}.
	**/
	static function inspect_tree(?opts:Null<lua.Table.AnyTable>):Dynamic;

	@:native("is_ancestor")
	private static function __is_ancestor(dest:nvim.type.TSNode, source:nvim.type.TSNode):Bool;

	/**
		 Determines whether a node is the ancestor of another
		
		@*param* `dest` — Possible ancestor
		
		@*param* `source` — Possible descendant
		
		
		@*return* `True` — if {dest} is an ancestor of {source}
	**/
	inline static function is_ancestor(dest:nvim.type.TSNode, source:nvim.type.TSNode):Bool {
		final dest:nvim.helper.Native.LuaObject<nvim.type.TSNode> = dest;
		final source:nvim.helper.Native.LuaObject<nvim.type.TSNode> = source;
		return __is_ancestor(dest, source);
	}

	@:native("is_in_node_range")
	private static function __is_in_node_range(node:nvim.type.TSNode, line:Int, col:Int):Bool;

	/**
		 Determines whether (line, col) position is in node range
		
		@*param* `node` — defining the range
		
		@*param* `line` — Line (0-based)
		
		@*param* `col` — Column (0-based)
		
		
		@*return* `True` — if the position is in node range
	**/
	inline static function is_in_node_range(node:nvim.type.TSNode, line:Int, col:Int):Bool {
		final node:nvim.helper.Native.LuaObject<nvim.type.TSNode> = node;
		return __is_in_node_range(node, line, col);
	}

	static var language : nvim.vim.treesitter.Language;

	/**
		 @nodoc
	**/
	static var language_version : Int;

	static var languagetree : nvim.type.vim.treesitter.LanguageTree;

	/**
		 @nodoc
	**/
	static var minimum_language_version : Int;

	@:native("node_contains")
	private static function __node_contains(node:nvim.type.TSNode, range:lua.Table.AnyTable):Bool;

	/**
		 Determines if a node contains a range
		
		
		@*return* `True` — if the {node} contains the {range}
	**/
	inline static function node_contains(node:nvim.type.TSNode, range:lua.Table.AnyTable):Bool {
		final node:nvim.helper.Native.LuaObject<nvim.type.TSNode> = node;
		final range:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = range;
		return __node_contains(node, range);
	}

	static var query : nvim.vim.treesitter.Query;

	/**
		 Starts or adjusts a |Visual| selection at cursor, based on tree nodes. The `target` parameter
		 decides the selection behavior.
		
		@*param* `target` — Decides the selection behavior.
		
		@*param* `count` — (default: 1) Expand or adjust the selection this many times.
		
		```lua
		target:
		    | 'parent'
		    | 'child'
		    | 'next'
		    | 'prev'
		    | 'extend_next'
		    | 'extend_prev'
		```
	**/
	static function select(target:String, ?count:Int):Dynamic;

	/**
		 Starts treesitter highlighting for a buffer
		
		 Can be used in an ftplugin or FileType autocommand.
		
		 Note: By default, disables regex syntax highlighting, which may be required for some plugins.
		 In this case, add `vim.bo.syntax = 'ON'` after the call to `start`.
		
		 Note: By default, the highlighter parses code asynchronously, using a segment time of 3ms.
		
		 Example:
		
		 ```lua
		 vim.api.nvim_create_autocmd( 'FileType', { pattern = 'tex',
		     callback = function(ev)
		         vim.treesitter.start(ev.buf, 'latex')
		         vim.bo[ev.buf].syntax = 'ON'  -- only if additional legacy syntax is needed
		     end
		 })
		 ```
		
		@*param* `buf` — (default: current buffer) Buffer to be highlighted
		
		@*param* `lang` — (default: from 'filetype') Language of the parser
	**/
	static function start(?buf:Int, ?lang:String):Dynamic;

	/**
		 Stops treesitter highlighting for a buffer
		
		@*param* `buf` — (default: current buffer) Buffer to stop highlighting
	**/
	static function stop(?buf:Null<Int>):Dynamic;

}