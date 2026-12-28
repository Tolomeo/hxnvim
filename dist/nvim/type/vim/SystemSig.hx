package nvim.type.vim;

extern enum abstract SystemSig(Int) from Int to Int {
	/**
		 Termination signal
	**/
	var TERM = 15;

	/**
		 Kill signal
	**/
	var KILL = 9;

	/**
		 Interrupt from keyboard
	**/
	var INT = 2;

	/**
		 Hangup
	**/
	var HUP = 1;

}