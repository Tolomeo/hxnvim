package nvim.vim;

@:native("vim.snippet") extern class Snippet {
	@:native("active")
	private static function __active(?filter:nvim.type.vim.snippet.ActiveFilter):Bool;

	/**
		 Returns `true` if there's an active snippet in the current buffer,
		 applying the given filter if provided.
		
		@*param* `filter` — Filter to constrain the search with:
		
		 - `direction` (vim.snippet.Direction): Navigation direction. Will return `true` if the snippet
		 can be jumped in the given direction.
	**/
	inline static function active(?filter:nvim.type.vim.snippet.ActiveFilter):Bool {
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim.snippet.ActiveFilter> = filter;
		return __active(filter);
	}

	/**
		 Expands the given snippet text.
		 Refer to https://microsoft.github.io/language-server-protocol/specification/#snippet_syntax
		 for the specification of valid input.
		
		 Tabstops are highlighted with |hl-SnippetTabstop| and |hl-SnippetTabstopActive|.
	**/
	static function expand(input:String):Dynamic;

	@:native("jump")
	private static function __jump(direction:nvim.type.vim.snippet.Direction):Dynamic;

	/**
		 Jumps to the next (or previous) placeholder in the current snippet, if possible.
		
		 By default `<Tab>` is setup to jump if a snippet is active. The default mapping looks like:
		
		 ```lua
		 vim.keymap.set({ 'i', 's' }, '<Tab>', function()
		    if vim.snippet.active({ direction = 1 }) then
		      return '<Cmd>lua vim.snippet.jump(1)<CR>'
		    else
		      return '<Tab>'
		    end
		  end, { desc = '...', expr = true, silent = true })
		 ```
		
		@*param* `direction` — Navigation direction. -1 for previous, 1 for next.
		
		```lua
		direction:
		    | -1
		    | 1
		```
	**/
	inline static function jump(direction:nvim.type.vim.snippet.Direction):Dynamic {
		final direction:nvim.helper.Native.LuaObject<nvim.type.vim.snippet.Direction> = direction;
		return __jump(direction);
	}

	@:optional
	static var session : Void;

	/**
		 Exits the current snippet.
	**/
	static function stop():Dynamic;

}