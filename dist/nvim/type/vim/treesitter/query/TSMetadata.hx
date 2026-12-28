package nvim.type.vim.treesitter.query;

@:structInit class TSMetadata {
	extern public var bo.commentstring : Null<String>;

	extern public var conceal : Null<String>;

	extern public var integer : Null<nvim.type.vim.treesitter.query.TSMetadata>;

	extern public var offset : Null<nvim.type.Range4>;

	extern public var range : Null<nvim.type.Range>;

	extern public var string : Null<haxe.extern.EitherType<String, Int>>;

}