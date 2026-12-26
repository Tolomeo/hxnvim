package nvim.type.ts;

/**
	Treesitter folding is done in two steps:
	(1) compute the fold levels with the syntax tree and cache the result (`compute_folds_levels`)
	(2) evaluate foldexpr for each window, which reads from the cache (`foldupdate`)
**/
@:structInit class FoldInfo {
	@:native("add_range")
	private extern function __add_range(self:nvim.type.ts.FoldInfo, srow:Int, erow:Int):Dynamic;

	/**
		@*param* `erow` — 0-indexed, exclusive
	**/
	inline private function add_range(self:nvim.type.ts.FoldInfo, srow:Int, erow:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.ts.FoldInfo> = self;
		return __add_range(self, srow, erow);
	}

	@:native("do_foldupdate")
	private extern function __do_foldupdate(self:nvim.type.ts.FoldInfo, bufnr:Any):Dynamic;

	inline private function do_foldupdate(self:nvim.type.ts.FoldInfo, bufnr:Any):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.ts.FoldInfo> = self;
		return __do_foldupdate(self, bufnr);
	}

	@:native("foldupdate")
	private extern function __foldupdate(self:nvim.type.ts.FoldInfo, bufnr:Any, srow:Int, erow:Int):Dynamic;

	/**
		 Update the folds in the windows that contain the buffer and use expr foldmethod (assuming that
		 the user doesn't use different foldexpr for the same buffer).
		
		 Nvim usually automatically updates folds when text changes, but it doesn't work here because
		 FoldInfo update is scheduled. So we do it manually.
		
		@*param* `erow` — 0-indexed, exclusive
	**/
	inline private function foldupdate(self:nvim.type.ts.FoldInfo, bufnr:Any, srow:Int, erow:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.ts.FoldInfo> = self;
		return __foldupdate(self, bufnr, srow, erow);
	}

	/**
		
		The range on which to evaluate foldexpr.
		When in insert mode, the evaluation is deferred to InsertLeave.
	**/
	@:optional
	extern public var foldupdate_range : Null<nvim.type.Range2>;

	/**
		the cached foldexpr result for each line
	**/
	extern public var levels : lua.Table<Int, String>;

	/**
		the cached raw fold levels
	**/
	extern public var levels0 : lua.Table<Int, Int>;

	@:luaDotMethod
	@:native("new")
	extern private function new_(buf:Int):nvim.type.ts.FoldInfo;

	/**
		
		The range edited since the last invocation of the callback scheduled in on_bytes.
		Should compute fold levels in this range.
	**/
	@:optional
	extern public var on_bytes_range : Null<nvim.type.Range2>;

	/**
		
		The treesitter parser associated with this buffer.
	**/
	@:optional
	extern public var parser : Null<nvim.type.vim.treesitter.LanguageTree>;

	@:native("remove_range")
	private extern function __remove_range(self:nvim.type.ts.FoldInfo, srow:Int, erow:Int):Dynamic;

	/**
		@*param* `erow` — 0-indexed, exclusive
	**/
	inline private function remove_range(self:nvim.type.ts.FoldInfo, srow:Int, erow:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.ts.FoldInfo> = self;
		return __remove_range(self, srow, erow);
	}

}