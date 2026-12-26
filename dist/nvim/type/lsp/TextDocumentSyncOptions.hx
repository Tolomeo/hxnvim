package nvim.type.lsp;

@:structInit class TextDocumentSyncOptions {
	/**
		
		Change notifications are sent to the server. See TextDocumentSyncKind.None, TextDocumentSyncKind.Full
		and TextDocumentSyncKind.Incremental. If omitted it defaults to TextDocumentSyncKind.None.
	**/
	@:optional
	extern public var change : Null<nvim.type.lsp.TextDocumentSyncKind>;

	/**
		
		Open and close notifications are sent to the server. If omitted open close notification should not
		be sent.
	**/
	@:optional
	extern public var openClose : Null<Bool>;

	/**
		
		If present save notifications are sent to the server. If omitted the notification should not be
		sent.
	**/
	@:optional
	extern public var save : Null<haxe.extern.EitherType<Bool, nvim.type.lsp.SaveOptions>>;

	/**
		
		If present will save notifications are sent to the server. If omitted the notification should not be
		sent.
	**/
	@:optional
	extern public var willSave : Null<Bool>;

	/**
		
		If present will save wait until requests are sent to the server. If omitted the request should not be
		sent.
	**/
	@:optional
	extern public var willSaveWaitUntil : Null<Bool>;

}