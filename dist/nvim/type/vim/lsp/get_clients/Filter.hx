package nvim.type.vim.lsp.get_clients;

/**
	 Key-value pairs used to filter the returned clients.
**/
@:structInit class Filter {
	/**
		
		 Also return uninitialized clients.
	**/
	@:optional
	extern private var _uninitialized : Null<Bool>;

	/**
		
		 Only return clients attached to this buffer
	**/
	@:optional
	extern public var bufnr : Null<Int>;

	/**
		 @inlinedoc
		
		 Only return clients with the given id
	**/
	@:optional
	extern public var id : Null<Int>;

	/**
		
		 Only return clients supporting the given method
	**/
	@:optional
	extern public var method : Null<nvim.type.vim.lsp.protocol.method.ClientToServer>;

	/**
		
		 Only return clients with the given name
	**/
	@:optional
	extern public var name : Null<String>;

}