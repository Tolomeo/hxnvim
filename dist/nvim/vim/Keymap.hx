package nvim.vim;

@:native("vim.keymap") extern class Keymap {
	@:native("del")
	private static function __del(modes:haxe.extern.EitherType<String, lua.Table<Int, String>>, lhs:String, ?opts:nvim.type.vim.keymap.del.Opts):Dynamic;

	/**
		 Remove an existing mapping.
		 Examples:
		
		 ```lua
		 vim.keymap.del('n', 'lhs')
		
		 vim.keymap.del({'n', 'i', 'v'}, '<leader>w', { buf = 5 })
		 ```
	**/
	inline static function del(modes:haxe.extern.EitherType<String, lua.Table<Int, String>>, lhs:String, ?opts:nvim.type.vim.keymap.del.Opts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.keymap.del.Opts> = opts;
		return __del(modes, lhs, opts);
	}

	@:native("set")
	private static function __set(modes:haxe.extern.EitherType<String, lua.Table<Int, String>>, lhs:String, rhs:haxe.extern.EitherType<String, haxe.Constraints.Function>, ?opts:nvim.type.vim.keymap.set.Opts):Dynamic;

	/**
		 Defines a |mapping| of |keycodes| to a function or keycodes.
		
		 Examples:
		
		 ```lua
		 -- Map "x" to a Lua function:
		 vim.keymap.set('n', 'x', function() print('real lua function') end)
		 -- Map "<leader>x" to multiple modes for the current buffer:
		 vim.keymap.set({'n', 'v'}, '<leader>x', vim.lsp.buf.references, { buf = 0 })
		 -- Map <Tab> to an expression (|:map-<expr>|):
		 vim.keymap.set('i', '<Tab>', function()
		   return vim.fn.pumvisible() == 1 and '<C-n>' or '<Tab>'
		 end, { expr = true })
		 -- Map "[%%" to a <Plug> mapping:
		 vim.keymap.set('n', '[%%', '<Plug>(MatchitNormalMultiBackward)')
		
		 -- Use `getregionpos(getpos('v'))` to get the "current visual selection":
		 vim.keymap.set('x', 'M', function()
		   local region = vim.fn.getregionpos(vim.fn.getpos('v'), vim.fn.getpos('.'), {
		     type = 'v',
		     exclusive = false,
		     eol = false,
		   })
		   local line1 = region[1][1][2]
		   local line2 = region[#region][1][2]
		   vim.print({ line1, line2 })
		 end)
		 ```
		
		@*param* `modes` — Mode "short-name" (see |nvim_set_keymap()|), or a list thereof.
		
		@*param* `lhs` — Left-hand side |{lhs}| of the mapping.
		
		@*param* `rhs` — Right-hand side |{rhs}| of the mapping, can be a Lua function.
	**/
	inline static function set(modes:haxe.extern.EitherType<String, lua.Table<Int, String>>, lhs:String, rhs:haxe.extern.EitherType<String, haxe.Constraints.Function>, ?opts:nvim.type.vim.keymap.set.Opts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.keymap.set.Opts> = opts;
		return __set(modes, lhs, rhs, opts);
	}

}