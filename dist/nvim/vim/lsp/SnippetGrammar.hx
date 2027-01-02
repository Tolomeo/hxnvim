package nvim.vim.lsp;

@:native("vim.lsp._snippet_grammar") extern class SnippetGrammar {
	static var NodeType : nvim.vim.lsp._snippet_grammar.NodeType;

	/**
		 Parses the given input into a snippet tree.
	**/
	static function parse(input:String):nvim.type.vim.snippet.Node<nvim.type.vim.snippet.SnippetData>;

}