package nvim.type;

@:structInit class STActiveRequest {
	/**
		the LSP request ID of the most recent request sent to the server
	**/
	@:optional
	extern public var request_id : Null<Int>;

	/**
		the document version associated with the most recent request
	**/
	@:optional
	extern public var version : Null<Int>;

}