package nvim.type.lsp;

@:structInit class StaleRequestSupportOptions {
	/**
		
		The client will actively cancel the request.
	**/
	extern public var cancel : Bool;

	/**
		
		The list of requests for which the client
		will retry the request if it receives a
		response with error code `ContentModified`
	**/
	extern public var retryOnContentModified : lua.Table<Int, String>;

}