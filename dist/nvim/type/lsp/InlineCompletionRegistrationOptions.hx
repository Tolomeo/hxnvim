package nvim.type.lsp;

/**
	Inline completion options used during static or dynamic registration.
	
**/
@:structInit class InlineCompletionRegistrationOptions {
	/**
		
		A document selector to identify the scope of the registration. If set to null
		the document selector provided on the client side will be used.
	**/
	extern public var documentSelector : haxe.extern.EitherType<nvim.type.lsp.DocumentSelector, nvim.type.lsp.Null>;

	/**
		
		The id used to register the request. The id can be used to deregister
		the request again. See also Registration#id.
	**/
	extern public var id : Null<String>;

	extern public var workDoneProgress : Null<Bool>;

}