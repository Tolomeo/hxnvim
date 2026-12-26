package nvim.type.vim.treesitter.query;

@:structInit class TSMetadata {
	@:optional
	extern public var bo.commentstring : Null<String>;

	@:optional
	extern public var conceal : Null<String>;

	@:optional
	extern public var integer : Null<nvim.type.vim.treesitter.query.TSMetadata>;

	@:optional
	extern public var offset : Null<nvim.type.Range4>;

	@:optional
	extern public var range : Null<nvim.type.Range>;

	@:optional
	extern public var string : Null<haxe.extern.EitherType<String, Int>>;

}