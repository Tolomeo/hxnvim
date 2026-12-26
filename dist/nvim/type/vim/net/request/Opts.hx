package nvim.type.vim.net.request;

@:structInit class Opts {
	/**
		
		Buffer to save the response body to.
	**/
	@:optional
	extern public var outbuf : Null<Int>;

	/**
		
		File path to save the response body to.
	**/
	@:optional
	extern public var outpath : Null<String>;

	/**
		
		Number of retries on transient failures (default: 3).
	**/
	@:optional
	extern public var retry : Null<Int>;

	/**
		
		Enables verbose output.
	**/
	@:optional
	extern public var verbose : Null<Bool>;

}