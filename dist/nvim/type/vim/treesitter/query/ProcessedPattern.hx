package nvim.type.vim.treesitter.query;

@:structInit class ProcessedPattern {
	extern public var directives : lua.Table<Int, nvim.type.vim.treesitter.query.ProcessedDirective>;

	extern public var predicates : lua.Table<Int, nvim.type.vim.treesitter.query.ProcessedPredicate>;

}