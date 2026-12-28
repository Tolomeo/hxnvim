package nvim.type.vim.lsp.get_clients;

/**
	 Key-value pairs used to filter the returned clients.
**/
@:structInit class Filter {
	/**
		
		 Also return uninitialized clients.
	**/
	extern private var _uninitialized : Null<Bool>;

	/**
		
		 Only return clients attached to this buffer
	**/
	extern public var bufnr : Null<Int>;

	/**
		 @inlinedoc
		
		 Only return clients with the given id
	**/
	extern public var id : Null<Int>;

	/**
		
		 Only return clients supporting the given method
	**/
	extern public var method : Null<nvim.type.vim.lsp.protocol.method.ClientToServer>;

	/**
		
		 Only return clients with the given name
	**/
	extern public var name : Null<String>;

}