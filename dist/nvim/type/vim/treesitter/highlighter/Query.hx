package nvim.type.vim.treesitter.highlighter;

@:structInit class Query {
	/**
		Parsed query, see |vim.treesitter.query.parse()|
		
	**/
	extern private var _query : Null<nvim.type.vim.treesitter.Query>;

	extern private function get_hl_from_capture(capture:Int):Null<Int>;

	extern private var hl_cache : lua.Table<Int, Int>;

	extern private var lang : String;

	@:luaDotMethod
	@:native("new")
	extern private function new_(lang:String, ?query_string:String):nvim.type.vim.treesitter.highlighter.Query;

	extern public function query():nvim.type.vim.treesitter.Query;

}