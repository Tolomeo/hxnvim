package nvim.type.lsp;

/**
	Static registration options to be returned in the initialize
	request.
**/
@:structInit class StaticRegistrationOptions {
	/**
		
		The id used to register the request. The id can be used to deregister
		the request again. See also Registration#id.
	**/
	@:optional
	extern public var id : Null<String>;

}