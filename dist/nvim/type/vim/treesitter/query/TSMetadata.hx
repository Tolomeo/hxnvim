package nvim.type.vim.treesitter.query;

@:structInit class TSMetadata {
	@:native("bo.commentstring")
	extern public var bo_dot_commentstring : Null<String>;

	extern public var conceal : Null<String>;

	extern public var offset : Null<nvim.type.Range4>;

	extern public var range : Null<nvim.type.Range>;

}