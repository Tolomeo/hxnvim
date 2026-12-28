package nvim.type.lsp;

@:structInit class ServerCompletionItemOptions {
	/**
		
		The server has support for completion item label
		details (see also `CompletionItemLabelDetails`) when
		receiving a completion item in a resolve call.
		
	**/
	extern public var labelDetailsSupport : Null<Bool>;

}