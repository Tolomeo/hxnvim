package nvim.vim.lsp._snippet_grammar;

@:native("vim.lsp._snippet_grammar.NodeType") extern class NodeType {
	static var Tabstop : nvim.type.vim.snippet.Type;

	static var Placeholder : nvim.type.vim.snippet.Type;

	static var Choice : nvim.type.vim.snippet.Type;

	static var Variable : nvim.type.vim.snippet.Type;

	static var Format : nvim.type.vim.snippet.Type;

	static var Text : nvim.type.vim.snippet.Type;

	static var Snippet : nvim.type.vim.snippet.Type;

}