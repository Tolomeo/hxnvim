package nvim.type.lsp;

@:structInit class TextDocumentSyncClientCapabilities {
	/**
		
		The client supports did save notifications.
	**/
	extern public var didSave : Null<Bool>;

	/**
		
		Whether text document synchronization supports dynamic registration.
	**/
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		The client supports sending will save notifications.
	**/
	extern public var willSave : Null<Bool>;

	/**
		
		The client supports sending a will save request and
		waits for a response providing text edits which will
		be applied to the document before it is saved.
	**/
	extern public var willSaveWaitUntil : Null<Bool>;

}