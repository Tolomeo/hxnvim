package nvim.type.vim.snippet;

extern enum abstract Type(Int) from Int to Int {
	var Variable = 4;

	var Text = 6;

	var Tabstop = 1;

	var Snippet = 7;

	var Placeholder = 2;

	var Format = 5;

	var Choice = 3;

}