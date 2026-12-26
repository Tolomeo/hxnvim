package nvim.type.lsp;

@:structInit class CancelParams {
	/**
		
		The request id to cancel.
	**/
	extern public var id : haxe.extern.EitherType<String, Int>;

}