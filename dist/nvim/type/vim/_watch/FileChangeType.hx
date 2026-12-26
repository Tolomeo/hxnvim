package nvim.type.vim._watch;

extern enum abstract FileChangeType(Int) from Int to Int {
	var Deleted = 3;

	var Created = 1;

	var Changed = 2;

}