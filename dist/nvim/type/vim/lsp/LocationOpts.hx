package nvim.type.vim.lsp;

@:structInit class LocationOpts {
	/**
		 Whether to use the |location-list| or the |quickfix| list in the default handler.
		 ```lua
		 vim.lsp.buf.definition({ loclist = true })
		 vim.lsp.buf.references(nil, { loclist = false })
		 ```
	**/
	@:optional
	extern public var loclist : Null<Bool>;

	/**
		
		 list-handler replacing the default handler.
		 Called for any non-empty result.
		 This table can be used with |setqflist()| or |setloclist()|. E.g.:
		 ```lua
		 local function on_list(options)
		   vim.fn.setqflist({}, ' ', options)
		   vim.cmd.cfirst()
		 end
		
		 vim.lsp.buf.definition({ on_list = on_list })
		 vim.lsp.buf.references(nil, { on_list = on_list })
		 ```
	**/
	@:optional
	extern public var on_list : Null<(t:nvim.type.vim.lsp.locationopts.OnList) -> Dynamic>;

	/**
		
		 Jump to existing window if buffer is already open.
	**/
	@:optional
	extern public var reuse_win : Null<Bool>;

}