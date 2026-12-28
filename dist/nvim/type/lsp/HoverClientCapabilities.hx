package nvim.type.lsp;

@:structInit class HoverClientCapabilities {
	/**
		
		Client supports the following content formats for the content
		property. The order describes the preferred format of the client.
	**/
	extern public var contentFormat : Null<lua.Table<Int, nvim.type.lsp.MarkupKind>>;

	/**
		
		Whether hover supports dynamic registration.
	**/
	extern public var dynamicRegistration : Null<Bool>;

}