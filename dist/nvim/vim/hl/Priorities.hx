package nvim.vim.hl;

/**
	 Table with default priorities used for highlighting:
	 - `syntax`: `50`, used for standard syntax highlighting
	 - `treesitter`: `100`, used for treesitter-based highlighting
	 - `semantic_tokens`: `125`, used for LSP semantic token highlighting
	 - `diagnostics`: `150`, used for code analysis such as diagnostics
	 - `user`: `200`, used for user-triggered highlights such as LSP document
	   symbols or `on_yank` autocommands
**/
@:native("vim.hl.priorities") extern class Priorities {
	static var diagnostics : Int;

	static var semantic_tokens : Int;

	static var syntax : Int;

	static var treesitter : Int;

	static var user : Int;

}