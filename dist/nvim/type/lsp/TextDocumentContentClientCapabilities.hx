package nvim.type.lsp;

/**
	Client capabilities for a text document content provider.
	
**/
@:structInit class TextDocumentContentClientCapabilities {
	/**
		
		Text document content provider supports dynamic registration.
	**/
	extern public var dynamicRegistration : Null<Bool>;

}