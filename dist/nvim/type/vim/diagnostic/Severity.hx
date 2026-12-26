package nvim.type.vim.diagnostic;

extern enum abstract Severity(Int) from Int to Int {
	var WARN = 2;

	var INFO = 3;

	var HINT = 4;

	var ERROR = 1;

}