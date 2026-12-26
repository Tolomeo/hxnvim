package nvim.type.nvim.spellfile;

/**
	 A table with the following fields:
**/
@:structInit class Opts {
	/**
		
		 Whether to ask user to confirm download.
		 (default: `true`)
	**/
	@:optional
	extern public var confirm : Null<Bool>;

	/**
		
		 Number of milliseconds after which the [vim.net.request()] times out.
		 (default: 15000)
	**/
	@:optional
	extern public var timeout_ms : Null<Int>;

	/**
		
		 The base URL from where the spellfiles are downloaded. Uses `g:spellfile_URL`
		 if it's set, otherwise https://ftp.nluug.nl/pub/vim/runtime/spell.
	**/
	@:optional
	extern public var url : Null<String>;

}