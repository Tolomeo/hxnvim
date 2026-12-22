package nvim.vim;

@:native("vim.net") extern class Net {
	@:native("request")
	private static function __request(url:String, ?opts:nvim.type.vim.net.request.Opts, ?on_response:(?err:String, ?response:nvim.type.vim.net.request.Response) -> Dynamic):{ var close : () -> Dynamic; };

	/**
		 Makes an HTTP GET request to the given URL, asynchronously passing the result to the specified
		 `on_response`, `outpath` or `outbuf`.
		
		 Examples:
		 ```lua
		 -- Write response body to file
		 vim.net.request('https://neovim.io/charter/', {
		   outpath = 'vision.html',
		 })
		
		 -- Process the response
		 vim.net.request(
		   'https://api.github.com/repos/neovim/neovim',
		   {},
		   function (err, res)
		     if err then return end
		     local stars = vim.json.decode(res.body).stargazers_count
		     vim.print(('Neovim currently has %d stars'):format(stars))
		   end
		 )
		
		 -- Write to both file and current buffer, but cancel it
		 local job = vim.net.request('https://neovim.io/charter/', {
		   outpath = 'vision.html',
		   outbuf = 0,
		 })
		 job:close()
		 ```
		
		@*param* `url` — The URL for the request.
		
		 parameter contains the raw response data (text or binary).
		
		@*return* — Table with method to cancel, similar to [vim.SystemObj].
	**/
	inline static function request(url:String, ?opts:nvim.type.vim.net.request.Opts, ?on_response:(?err:String, ?response:nvim.type.vim.net.request.Response) -> Dynamic):{ var close : () -> Dynamic; } {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.net.request.Opts> = opts;
		return __request(url, opts, on_response);
	}

}