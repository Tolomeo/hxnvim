package nvim.type.vim;

/**
	 @nodoc
**/
@:structInit class Option {
	@:native("append")
	private extern function __append(self:nvim.type.vim.Option, value:String):Dynamic;

	/**
		 Append a value to string-style options. See |:set+=|
		
		 These are equivalent:
		
		 ```lua
		 vim.opt.formatoptions:append('j')
		 vim.opt.formatoptions = vim.opt.formatoptions + 'j'
		 ```
		
		@*param* `value` — Value to append
		
		 luacheck: no unused
	**/
	inline public function append(self:nvim.type.vim.Option, value:String):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.Option> = self;
		return __append(self, value);
	}

	@:native("get")
	private extern function __get(self:nvim.type.vim.Option):Null<haxe.extern.EitherType<Bool, haxe.extern.EitherType<String, Int>>>;

	/**
		 Returns a Lua-representation of the option. Boolean, number and string
		 values will be returned in exactly the same fashion.
		
		 For values that are comma-separated lists, an array will be returned with
		 the values as entries in the array:
		
		 ```lua
		 vim.cmd [[set wildignore=*.pyc,*.o]]
		
		 vim.print(vim.opt.wildignore:get())
		 -- { "*.pyc", "*.o", }
		
		 for _, ignore_pattern in ipairs(vim.opt.wildignore:get()) do
		     print("Will ignore:", ignore_pattern)
		 end
		 -- Will ignore: *.pyc
		 -- Will ignore: *.o
		 ```
		
		 For values that are comma-separated maps, a table will be returned with
		 the names as keys and the values as entries:
		
		 ```lua
		 vim.cmd [[set listchars=space:_,tab:>~]]
		
		 vim.print(vim.opt.listchars:get())
		 --  { space = "_", tab = ">~", }
		
		 for char, representation in pairs(vim.opt.listchars:get()) do
		     print(char, "=>", representation)
		 end
		 ```
		
		 For values that are lists of flags, a set will be returned with the flags
		 as keys and `true` as entries.
		
		 ```lua
		 vim.cmd [[set formatoptions=njtcroql]]
		
		 vim.print(vim.opt.formatoptions:get())
		 -- { n = true, j = true, c = true, ... }
		
		 local format_opts = vim.opt.formatoptions:get()
		 if format_opts.j then
		     print("J is enabled!")
		 end
		 ```
		
		@*return* `value` — of option
	**/
	inline public function get(self:nvim.type.vim.Option):Null<haxe.extern.EitherType<Bool, haxe.extern.EitherType<String, Int>>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.Option> = self;
		return __get(self);
	}

	@:native("prepend")
	private extern function __prepend(self:nvim.type.vim.Option, value:String):Dynamic;

	/**
		 Prepend a value to string-style options. See |:set^=|
		
		 These are equivalent:
		
		 ```lua
		 vim.opt.wildignore:prepend('*.o')
		 vim.opt.wildignore = vim.opt.wildignore ^ '*.o'
		 ```
		
		@*param* `value` — Value to prepend
		
		 luacheck: no unused
	**/
	inline public function prepend(self:nvim.type.vim.Option, value:String):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.Option> = self;
		return __prepend(self, value);
	}

	@:native("remove")
	private extern function __remove(self:nvim.type.vim.Option, value:String):Dynamic;

	/**
		 Remove a value from string-style options. See |:set-=|
		
		 These are equivalent:
		
		 ```lua
		 vim.opt.wildignore:remove('*.pyc')
		 vim.opt.wildignore = vim.opt.wildignore - '*.pyc'
		 ```
		
		@*param* `value` — Value to remove
		
		 luacheck: no unused
	**/
	inline public function remove(self:nvim.type.vim.Option, value:String):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.Option> = self;
		return __remove(self, value);
	}

}