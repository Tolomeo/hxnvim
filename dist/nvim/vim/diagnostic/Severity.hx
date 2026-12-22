package nvim.vim.diagnostic;

@:native("vim.diagnostic.severity") extern class Severity {
	static var ERROR : nvim.type.vim.diagnostic.Severity;

	static var WARN : nvim.type.vim.diagnostic.Severity;

	static var INFO : nvim.type.vim.diagnostic.Severity;

	static var HINT : nvim.type.vim.diagnostic.Severity;

}