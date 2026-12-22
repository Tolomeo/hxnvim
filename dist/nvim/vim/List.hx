package nvim.vim;

@:native("vim.list") extern class List {
	@:native("bisect")
	private static function __bisect<T>(t:lua.Table<Int, T>, val:T, ?opts:nvim.type.vim.list.bisect.Opts):Int;

	/**
		 Search for a position in a sorted |lua-list| {t} where {val} can be inserted while keeping the
		 list sorted.
		
		 Use {bound} to determine whether to return the first or the last position,
		 defaults to "lower", i.e., the first position.
		
		 NOTE: Behavior is undefined on unsorted lists!
		
		 Example:
		 ```lua
		
		 local t = { 1, 2, 2, 3, 3, 3 }
		 local first = vim.list.bisect(t, 3)
		 -- `first` is `val`'s first index if found,
		 -- useful for existence checks.
		 print(t[first]) -- 3
		
		 local last = vim.list.bisect(t, 3, { bound = 'upper' })
		 -- Note that `last` is 7, not 6,
		 -- this is suitable for insertion.
		
		 table.insert(t, last, 4)
		 -- t is now { 1, 2, 2, 3, 3, 3, 4 }
		
		 -- You can use lower bound and upper bound together
		 -- to obtain the range of occurrences of `val`.
		
		 -- 3 is in [first, last)
		 for i = first, last - 1 do
		   print(t[i]) -- { 3, 3, 3 }
		 end
		 ```
		
		@*param* `t` — A comparable list.
		
		@*param* `val` — The value to search.
		
		@*return* `index` — serves as either the lower bound or the upper bound position.
	**/
	inline static function bisect<T>(t:Array<T>, val:T, ?opts:nvim.type.vim.list.bisect.Opts):Int {
		final t:nvim.helper.Native.LuaArray<T> = t;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.list.bisect.Opts> = opts;
		return __bisect(t, val, opts);
	}

	@:native("unique")
	private static function __unique<T>(t:lua.Table<Int, T>, ?key:(x:T) -> Any):lua.Table<Int, T>;

	/**
		 Removes duplicate values from a |lua-list| in-place.
		
		 Only the first occurrence of each value is kept.
		 The operation is performed in-place and the input table is modified.
		
		 Accepts an optional `key` argument, which if provided is called for each
		 value in the list to compute a hash key for uniqueness comparison.
		 This is useful for deduplicating table values or complex objects.
		 If `key` returns `nil` for a value, that value will be considered unique,
		 even if multiple values return `nil`.
		
		 Example:
		 ```lua
		
		 local t = {1, 2, 2, 3, 1}
		 vim.list.unique(t)
		 -- t is now {1, 2, 3}
		
		 local t = { {id=1}, {id=2}, {id=1} }
		 vim.list.unique(t, function(x) return x.id end)
		 -- t is now { {id=1}, {id=2} }
		 ```
		
		 @since 14
		
		@*param* `key` — Optional hash function to determine uniqueness of values
		
		@*return* — : The deduplicated list
		
		 @see |Iter:unique()|
	**/
	inline static function unique<T>(t:Array<T>, ?key:(x:T) -> Any):lua.Table<Int, T> {
		final t:nvim.helper.Native.LuaArray<T> = t;
		return __unique(t, key);
	}

}