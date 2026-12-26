package nvim.type.lsp;

@:structInit class ClientShowMessageActionItemOptions {
	/**
		
		Whether the client supports additional attributes which
		are preserved and send back to the server in the
		request's response.
	**/
	@:optional
	extern public var additionalPropertiesSupport : Null<Bool>;

}