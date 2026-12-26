package nvim.type.lsp;

/**
	A previous result id in a workspace pull request.
	
**/
@:structInit class PreviousResultId {
	/**
		
		The URI for which the client knowns a
		result id.
	**/
	extern public var uri : nvim.type.lsp.DocumentUri;

	/**
		
		The value of the previous result id.
	**/
	extern public var value : String;

}