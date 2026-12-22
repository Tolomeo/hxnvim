package nvim.vim;

@:native("vim.hl") extern class Hl {
	/**
		 Highlight the yanked text during a |TextYankPost| event.
		
		 Add the following to your `init.vim`:
		
		 ```vim
		 autocmd TextYankPost * silent! lua vim.hl.on_yank {higroup='Visual', timeout=300}
		 ```
		
		@*param* `opts` — Optional parameters
		
		              - event     event structure (default vim.v.event)
		              - higroup   highlight group for yanked region (default "IncSearch")
		              - on_macro  highlight when executing macro (default false)
		              - on_visual highlight when yanking visual selection (default true)
		              - priority  integer priority (default |vim.hl.priorities|`.user`)
		              - timeout   time in ms before highlight is cleared (default 150)
	**/
	static function on_yank(?opts:Null<lua.Table.AnyTable>):Dynamic;

	@:native("range")
	private static function __range(buf:Int, ns:Int, higroup:String, start:haxe.extern.EitherType<String, { var 1 : Int; var 2 : Int; }>, finish:haxe.extern.EitherType<String, { var 1 : Int; var 2 : Int; }>, ?opts:nvim.type.vim.hl.range.Opts):nvim.helper.Multireturn<Null<nvim.type.uv.UvTimerT>, Null<() -> Dynamic>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Apply highlight group to range of text.
		
		@*param* `buf` — Buffer number to apply highlighting to
		
		@*param* `ns` — Namespace to add highlight to
		
		@*param* `higroup` — Highlight group to use for highlighting
		
		@*param* `start` — Start of region as a (line, column) tuple or string accepted by |getpos()|
		
		@*param* `finish` — End of region as a (line, column) tuple or string accepted by |getpos()|
		
		@*return* `range_timer` — A timer which manages how much time the
		
		 highlight has left
		
		@*return* `range_clear` — A function which allows clearing the highlight manually.
		
		 nil is returned if timeout is not specified
	**/
	inline static function range(buf:Int, ns:Int, higroup:String, start:haxe.extern.EitherType<String, { var 1 : Int; var 2 : Int; }>, finish:haxe.extern.EitherType<String, { var 1 : Int; var 2 : Int; }>, ?opts:nvim.type.vim.hl.range.Opts):nvim.helper.Multireturn.Return2<Null<nvim.type.uv.UvTimerT>, Null<() -> Dynamic>> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.hl.range.Opts> = opts;
		return __range(buf, ns, higroup, start, finish, opts);
	}

}