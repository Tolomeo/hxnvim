package nvim.type.lsp;

/**
	Inlay hint options used during static registration.
	
**/
@:structInit class InlayHintOptions {
	/**
		
		The server provides support to resolve additional
		information for an inlay hint item.
	**/
	@:optional
	extern public var resolveProvider : Null<Bool>;

	@:optional
	extern public var workDoneProgress : Null<Bool>;

}