package nvim.type.vim.lsp.rpc;

extern enum abstract ClientErrors(Int) from Int to Int {
	var SERVERRESULTCALLBACKERROR = 7;

	var SERVERREQUESTHANDLERERROR = 6;

	var READERROR = 4;

	var NOTIFICATIONHANDLERERROR = 5;

	var NORESULTCALLBACKFOUND = 3;

	var INVALIDSERVERMESSAGE = 1;

	var INVALIDSERVERJSON = 2;

}