package nvim.type;

extern enum abstract ElementType(Int) from Int to Int {
	var Space = 1;

	var Overlap = 3;

	var Diagnostic = 2;

	var Blank = 4;

}