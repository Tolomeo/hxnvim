package nvim.type.man;

extern enum abstract Attribute(Int) from Int to Int {
	var Underline = 2;

	var None = 0;

	var Italic = 3;

	var Bold = 1;

}