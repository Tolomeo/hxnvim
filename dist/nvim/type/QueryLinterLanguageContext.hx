package nvim.type;

/**
	 Contains language dependent context for the query linter
**/
@:structInit class QueryLinterLanguageContext {
	/**
		Whether this is the first language of a linter run checking queries for multiple `langs`
	**/
	extern public var is_first_lang : Bool;

	/**
		Current `lang` of the targeted parser
	**/
	@:optional
	extern public var lang : Null<String>;

	/**
		Parser info returned by vim.treesitter.language.inspect
	**/
	@:optional
	extern public var parser_info : Null<lua.Table.AnyTable>;

}