package nvim.type.vim;

extern enum abstract SystemSig(Int) from Int to Int {
	var TERM = 15;

	var KILL = 9;

	var INT = 2;

	var HUP = 1;

}