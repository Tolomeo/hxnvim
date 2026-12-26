package nvim.type.vim.treesitter.highlighter;

@:structInit class Query {
	/**
		Parsed query, see |vim.treesitter.query.parse()|
		
	**/
	@:optional
	extern private var _query : Null<nvim.type.vim.treesitter.Query>;

	@:native("get_hl_from_capture")
	private extern function __get_hl_from_capture(self:nvim.type.vim.treesitter.highlighter.Query, capture:Int):Null<Int>;

	inline private function get_hl_from_capture(self:nvim.type.vim.treesitter.highlighter.Query, capture:Int):Null<Int> {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.highlighter.Query> = self;
		return __get_hl_from_capture(self, capture);
	}

	extern private var hl_cache : lua.Table<Int, Int>;

	extern private var lang : String;

	@:luaDotMethod
	@:native("new")
	extern private function new_(lang:String, ?query_string:String):nvim.type.vim.treesitter.highlighter.Query;

	@:native("query")
	private extern function __query(self:nvim.type.vim.treesitter.highlighter.Query):nvim.type.vim.treesitter.Query;

	inline public function query(self:nvim.type.vim.treesitter.highlighter.Query):nvim.type.vim.treesitter.Query {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.highlighter.Query> = self;
		return __query(self);
	}

}