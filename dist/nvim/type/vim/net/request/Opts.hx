package nvim.type.vim.net.request;

@:structInit class Opts {
	/**
		
		Buffer to save the response body to.
	**/
	extern public var outbuf : Null<Int>;

	/**
		
		File path to save the response body to.
	**/
	extern public var outpath : Null<String>;

	/**
		
		Number of retries on transient failures (default: 3).
	**/
	extern public var retry : Null<Int>;

	/**
		
		Enables verbose output.
	**/
	extern public var verbose : Null<Bool>;

}