package nvim.type;

@:structInit class Iter {
	@:native("__call")
	@:luaDotMethod
	private extern function ____call(self:nvim.type.Iter):Dynamic;

	inline public function __call(self:nvim.type.Iter):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return ____call(self);
	}

	/**
		The underlying function that returns the next value(s) from the source.
	**/
	@:luaDotMethod
	extern public function _next():Dynamic;

	extern public var _peeked : Any;

	@:native("all")
	private extern function __all(self:nvim.type.Iter, pred:(___:haxe.Rest<Any>) -> Bool):Bool;

	/**
		 Returns true if all items in the iterator match the given predicate.
		
		@*param* `pred` — Predicate function. Takes all values returned from the previous
		
		                          stage in the pipeline as arguments and returns true if the
		                          predicate matches.
	**/
	inline public function all(self:nvim.type.Iter, pred:(___:haxe.Rest<Any>) -> Bool):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __all(self, pred);
	}

	@:native("any")
	private extern function __any(self:nvim.type.Iter, pred:(___:haxe.Rest<Any>) -> Bool):Bool;

	/**
		 Returns true if any of the items in the iterator match the given predicate.
		
		@*param* `pred` — Predicate function. Takes all values returned from the previous
		
		                          stage in the pipeline as arguments and returns true if the
		                          predicate matches.
	**/
	inline public function any(self:nvim.type.Iter, pred:(___:haxe.Rest<Any>) -> Bool):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __any(self, pred);
	}

	@:native("each")
	private extern function __each(self:nvim.type.Iter, f:(___:haxe.Rest<Any>) -> Dynamic):Dynamic;

	/**
		 Calls a function once for each item in the pipeline, draining the iterator.
		
		 For functions with side effects. To modify the values in the iterator, use |Iter:map()|.
		
		@*param* `f` — Function to execute for each item in the pipeline.
		
		                  Takes all of the values returned by the previous stage
		                  in the pipeline as arguments.
	**/
	inline public function each(self:nvim.type.Iter, f:(___:haxe.Rest<Any>) -> Dynamic):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __each(self, f);
	}

	@:native("enumerate")
	private extern function __enumerate(self:nvim.type.Iter):nvim.type.Iter;

	/**
		 Yields the item index (count) and value for each item of an iterator pipeline.
		
		 For list tables, this is more efficient:
		
		 ```lua
		 vim.iter(ipairs(t))
		 ```
		
		 instead of:
		
		 ```lua
		 vim.iter(t):enumerate()
		 ```
		
		 Example:
		
		 ```lua
		
		 local it = vim.iter(vim.gsplit('abc', '')):enumerate()
		 it:next()
		 -- 1	'a'
		 it:next()
		 -- 2	'b'
		 it:next()
		 -- 3	'c'
		
		 ```
	**/
	inline public function enumerate(self:nvim.type.Iter):nvim.type.Iter {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __enumerate(self);
	}

	@:native("filter")
	private extern function __filter(self:nvim.type.Iter, f:(___:haxe.Rest<Any>) -> Bool):nvim.type.Iter;

	/**
		 Filters an iterator pipeline.
		
		 Example:
		
		 ```lua
		 local bufs = vim.iter(vim.api.nvim_list_bufs()):filter(vim.api.nvim_buf_is_loaded)
		 ```
		
		@*param* `f` — Takes all values returned from the previous stage
		
		                       in the pipeline and returns false or nil if the
		                       current iterator element should be removed.
	**/
	inline public function filter(self:nvim.type.Iter, f:(___:haxe.Rest<Any>) -> Bool):nvim.type.Iter {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __filter(self, f);
	}

	@:native("find")
	private extern function __find(self:nvim.type.Iter, f:Any):Any;

	/**
		 Find the first value in the iterator that satisfies the given predicate.
		
		 Advances the iterator. Returns nil and drains the iterator if no value is found.
		
		 Examples:
		
		 ```lua
		
		 local it = vim.iter({ 3, 6, 9, 12 })
		 it:find(12)
		 -- 12
		
		 local it = vim.iter({ 3, 6, 9, 12 })
		 it:find(20)
		 -- nil
		
		 local it = vim.iter({ 3, 6, 9, 12 })
		 it:find(function(v) return v % 4 == 0 end)
		 -- 12
		
		 ```
	**/
	inline public function find(self:nvim.type.Iter, f:Any):Any {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __find(self, f);
	}

	@:native("flatten")
	private extern function __flatten(self:nvim.type.Iter, ?depth:Float):nvim.type.Iter;

	/**
		 Flattens a |list-iterator|, un-nesting nested values up to the given {depth}.
		 Errors if it attempts to flatten a dict-like value.
		
		 Examples:
		
		 ```lua
		 vim.iter({ 1, { 2 }, { { 3 } } }):flatten():totable()
		 -- { 1, 2, { 3 } }
		
		 vim.iter({1, { { a = 2 } }, { 3 } }):flatten():totable()
		 -- { 1, { a = 2 }, 3 }
		
		 vim.iter({ 1, { { a = 2 } }, { 3 } }):flatten(math.huge):totable()
		 -- error: attempt to flatten a dict-like table
		 ```
		
		@*param* `depth` — Depth to which |list-iterator| should be flattened
		
		                        (defaults to 1)
		 luacheck: no unused args
	**/
	inline public function flatten(self:nvim.type.Iter, ?depth:Float):nvim.type.Iter {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __flatten(self, depth);
	}

	@:native("fold")
	private extern function __fold<A>(self:nvim.type.Iter, init:A, f:(acc:A, ___:haxe.Rest<Any>) -> A):A;

	/**
		 Folds ("reduces") an iterator into a single value. [Iter:reduce()](file:///usr/local/share/nvim/runtime/lua/vim)
		
		 Examples:
		
		 ```lua
		 -- Create a new table with only even values
		 vim.iter({ a = 1, b = 2, c = 3, d = 4 })
		   :filter(function(k, v) return v % 2 == 0 end)
		   :fold({}, function(acc, k, v)
		     acc[k] = v
		     return acc
		   end) --> { b = 2, d = 4 }
		
		 -- Get the "maximum" item of an iterable.
		 vim.iter({ -99, -4, 3, 42, 0, 0, 7 })
		   :fold({}, function(acc, v)
		     acc.max = math.max(v, acc.max or v)
		     return acc
		   end) --> { max = 42 }
		 ```
		
		
		@*param* `init` — Initial value of the accumulator.
		
		@*param* `f` — Accumulation function.
	**/
	inline public function fold<A>(self:nvim.type.Iter, init:A, f:(acc:A, ___:haxe.Rest<Any>) -> A):A {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __fold(self, init, f);
	}

	@:native("join")
	private extern function __join(self:nvim.type.Iter, delim:String):String;

	/**
		 Collect the iterator into a delimited string.
		
		 Each element in the iterator is joined into a string separated by {delim}.
		
		 Consumes the iterator.
		
		 @since 12
		
		@*param* `delim` — Delimiter
	**/
	inline public function join(self:nvim.type.Iter, delim:String):String {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __join(self, delim);
	}

	@:native("last")
	private extern function __last(self:nvim.type.Iter):Any;

	/**
		 Drains the iterator and returns the last item.
		
		 Example:
		
		 ```lua
		
		 local it = vim.iter(vim.gsplit('abcdefg', ''))
		 it:last()
		 -- 'g'
		
		 local it = vim.iter({ 3, 6, 9, 12, 15 })
		 it:last()
		 -- 15
		
		 ```
	**/
	inline public function last(self:nvim.type.Iter):Any {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __last(self);
	}

	@:native("map")
	private extern function __map(self:nvim.type.Iter, f:(___:haxe.Rest<Any>) -> Any):nvim.type.Iter;

	/**
		 Maps the items of an iterator pipeline to the values returned by `f`.
		
		 If the map function returns nil, the value is filtered from the iterator.
		
		 Example:
		
		 ```lua
		 local it = vim.iter({ 1, 2, 3, 4 }):map(function(v)
		   if v % 2 == 0 then
		     return v * 3
		   end
		 end)
		 it:totable()
		 -- { 6, 12 }
		 ```
		
		@*param* `f` — Mapping function. Takes all values returned from
		
		                      the previous stage in the pipeline as arguments
		                      and returns one or more new values, which are used
		                      in the next pipeline stage. Nil return values
		                      are filtered from the output.
	**/
	inline public function map(self:nvim.type.Iter, f:(___:haxe.Rest<Any>) -> Any):nvim.type.Iter {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __map(self, f);
	}

	/**
		 Creates a new Iter object from a table or other |iterable|.
		
		@*param* `src` — Table or iterator to drain values from
	**/
	@:luaDotMethod
	@:native("new")
	extern private function new_(src:haxe.extern.EitherType<haxe.Constraints.Function, lua.Table.AnyTable>, ___:haxe.Rest<Dynamic>):nvim.type.Iter;

	@:native("next")
	private extern function __next():nvim.helper.Multireturn<Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>>;

	/**
		 Gets the next value from the iterator.
		
		 Example:
		
		 ```lua
		
		 local it = vim.iter(string.gmatch('1 2 3', '%d+')):map(tonumber)
		 it:next()
		 -- 1
		 it:next()
		 -- 2
		 it:next()
		 -- 3
		
		 ```
	**/
	inline public function next():nvim.helper.Multireturn.Return6<Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>> {
		return __next();
	}

	@:native("nth")
	private extern function __nth(self:nvim.type.Iter, n:Float):Any;

	/**
		 Gets the nth value of an iterator (and advances to it).
		
		 If `n` is negative, offsets from the end of a |list-iterator|.
		
		 Example:
		
		 ```lua
		 local it = vim.iter({ 3, 6, 9, 12 })
		 it:nth(2)
		 -- 6
		 it:nth(2)
		 -- 12
		
		 local it2 = vim.iter({ 3, 6, 9, 12 })
		 it2:nth(-2)
		 -- 9
		 it2:nth(-2)
		 -- 3
		 ```
		
		@*param* `n` — Index of the value to return. May be negative if the source is a |list-iterator|.
	**/
	inline public function nth(self:nvim.type.Iter, n:Float):Any {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __nth(self, n);
	}

	@:native("peek")
	private extern function __peek(self:nvim.type.Iter):Any;

	/**
		 Gets the next value from the iterator without consuming it.
		
		 The value returned by |Iter:peek()| will be returned again by the next call
		 to |Iter:next()|.
		
		 Example:
		
		 ```lua
		
		 local it = vim.iter({ 3, 6, 9, 12 })
		 it:peek()
		 -- 3
		 it:peek()
		 -- 3
		 it:next()
		 -- 3
		
		 ```
	**/
	inline public function peek(self:nvim.type.Iter):Any {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __peek(self);
	}

	@:native("pop")
	private extern function __pop(self:nvim.type.Iter):Any;

	/**
		 "Pops" a value from a |list-iterator| (gets the last value and decrements the tail).
		
		 Example:
		
		 ```lua
		 local it = vim.iter({1, 2, 3, 4})
		 it:pop()
		 -- 4
		 it:pop()
		 -- 3
		 ```
	**/
	inline public function pop(self:nvim.type.Iter):Any {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __pop(self);
	}

	@:native("rev")
	private extern function __rev(self:nvim.type.Iter):nvim.type.Iter;

	/**
		 Reverses a |list-iterator| pipeline.
		
		 Example:
		
		 ```lua
		
		 local it = vim.iter({ 3, 6, 9, 12 }):rev()
		 it:totable()
		 -- { 12, 9, 6, 3 }
		
		 ```
	**/
	inline public function rev(self:nvim.type.Iter):nvim.type.Iter {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __rev(self);
	}

	@:native("rfind")
	private extern function __rfind(self:nvim.type.Iter, f:Any):Any;

	/**
		 Gets the first value satisfying a predicate, from the end of a |list-iterator|.
		
		 Advances the iterator. Returns nil and drains the iterator if no value is found.
		
		 Examples:
		
		 ```lua
		
		 local it = vim.iter({ 1, 2, 3, 2, 1 }):enumerate()
		 it:rfind(1)
		 -- 5	1
		 it:rfind(1)
		 -- 1	1
		
		 ```
		
		
		 luacheck: no unused args
	**/
	inline public function rfind(self:nvim.type.Iter, f:Any):Any {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __rfind(self, f);
	}

	@:native("rpeek")
	private extern function __rpeek(self:nvim.type.Iter):Any;

	/**
		 Gets the last value of a |list-iterator| without consuming it.
		
		 Example:
		
		 ```lua
		 local it = vim.iter({1, 2, 3, 4})
		 it:rpeek()
		 -- 4
		 it:rpeek()
		 -- 4
		 it:pop()
		 -- 4
		 ```
	**/
	inline public function rpeek(self:nvim.type.Iter):Any {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __rpeek(self);
	}

	@:native("rskip")
	private extern function __rskip(self:nvim.type.Iter, n:Float):nvim.type.Iter;

	/**
		 Discards `n` values from the end of a |list-iterator| pipeline.
		
		 Example:
		
		 ```lua
		 local it = vim.iter({ 1, 2, 3, 4, 5 }):rskip(2)
		 it:next()
		 -- 1
		 it:pop()
		 -- 3
		 ```
		
		@*param* `n` — Number of values to skip.
		
		 luacheck: no unused args
	**/
	inline public function rskip(self:nvim.type.Iter, n:Float):nvim.type.Iter {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __rskip(self, n);
	}

	@:native("skip")
	private extern function __skip(self:nvim.type.Iter, n:haxe.extern.EitherType<Int, (___:haxe.Rest<Any>) -> Bool>):nvim.type.Iter;

	/**
		 Skips `n` values of an iterator pipeline, or skips values while a predicate returns |lua-truthy|.
		
		 When a predicate is used, skipping stops at the first value for which the
		 predicate returns non-truthy. That value is not consumed and will be returned
		 by the next call to |Iter:next()|
		
		 Example:
		
		 ```lua
		
		 local it = vim.iter({ 3, 6, 9, 12 }):skip(2)
		 it:next()
		 -- 9
		
		 local function pred(x) return x < 10 end
		 local it2 = vim.iter({ 3, 6, 9, 12 }):skip(pred)
		 it2:next()
		 -- 12
		 ```
		
		@*param* `n` — Number of values to skip or a predicate.
	**/
	inline public function skip(self:nvim.type.Iter, n:haxe.extern.EitherType<Int, (___:haxe.Rest<Any>) -> Bool>):nvim.type.Iter {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __skip(self, n);
	}

	@:native("slice")
	private extern function __slice(self:nvim.type.Iter, first:Float, last:Float):nvim.type.Iter;

	/**
		 Sets the start and end of a |list-iterator| pipeline.
		
		 Equivalent to `:skip(first - 1):rskip(len - last + 1)`.
		
		 luacheck: no unused args
	**/
	inline public function slice(self:nvim.type.Iter, first:Float, last:Float):nvim.type.Iter {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __slice(self, first, last);
	}

	@:native("take")
	private extern function __take(self:nvim.type.Iter, n:haxe.extern.EitherType<Int, (___:haxe.Rest<Any>) -> Bool>):nvim.type.Iter;

	/**
		 Transforms an iterator to yield only the first n values, or all values
		 satisfying a predicate.
		
		 Example:
		
		 ```lua
		 local it = vim.iter({ 1, 2, 3, 4 }):take(2)
		 it:next()
		 -- 1
		 it:next()
		 -- 2
		 it:next()
		 -- nil
		
		 local function pred(x) return x < 2 end
		 local it2 = vim.iter({ 1, 2, 3, 4 }):take(pred)
		 it2:next()
		 -- 1
		 it2:next()
		 -- nil
		 ```
		
		@*param* `n` — Number of values to take or a predicate.
	**/
	inline public function take(self:nvim.type.Iter, n:haxe.extern.EitherType<Int, (___:haxe.Rest<Any>) -> Bool>):nvim.type.Iter {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __take(self, n);
	}

	@:native("totable")
	private extern function __totable(self:nvim.type.Iter):lua.Table.AnyTable;

	/**
		 Collect the iterator into a table.
		
		 The resulting table depends on the initial source in the iterator pipeline.
		 Array-like tables and function iterators will be collected into an array-like
		 table. If multiple values are returned from the final stage in the iterator
		 pipeline, each value will be included in a table.
		
		 Examples:
		
		 ```lua
		 vim.iter(string.gmatch('100 20 50', '%d+')):map(tonumber):totable()
		 -- { 100, 20, 50 }
		
		 vim.iter({ 1, 2, 3 }):map(function(v) return v, 2 * v end):totable()
		 -- { { 1, 2 }, { 2, 4 }, { 3, 6 } }
		
		 vim.iter({ a = 1, b = 2, c = 3 }):filter(function(k, v) return v % 2 ~= 0 end):totable()
		 -- { { 'a', 1 }, { 'c', 3 } }
		 ```
		
		 The generated table is an array-like table with consecutive, numeric indices.
		 To create a map-like table with arbitrary keys, use |Iter:fold()|.
	**/
	inline public function totable(self:nvim.type.Iter):lua.Table.AnyTable {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __totable(self);
	}

	@:native("unique")
	private extern function __unique(self:nvim.type.Iter, ?key:(___:haxe.Rest<Any>) -> Any):nvim.type.Iter;

	/**
		 Removes duplicate values from an iterator pipeline.
		
		 Only the first occurrence of each value is kept.
		
		 Accepts an optional `key` argument, which if provided is called for each
		 value in the iterator to compute a hash key for uniqueness comparison. This is
		 useful for deduplicating table values or complex objects.
		 If `key` returns `nil` for a value, that value will be considered unique,
		 even if multiple values return `nil`.
		
		 If a function-based iterator returns multiple arguments, uniqueness is
		 checked based on the first return value. To change this behavior, specify
		 `key`.
		
		 Examples:
		
		 ```lua
		 vim.iter({ 1, 2, 2, 3, 2 }):unique():totable()
		 -- { 1, 2, 3 }
		
		 vim.iter({ {id=1}, {id=2}, {id=1} })
		   :unique(function(x)
		     return x.id
		   end)
		   :totable()
		 -- { {id=1}, {id=2} }
		 ```
		
		@*param* `key` — Optional hash function to determine uniqueness of values.
	**/
	inline public function unique(self:nvim.type.Iter, ?key:(___:haxe.Rest<Any>) -> Any):nvim.type.Iter {
		final self:nvim.helper.Native.LuaObject<nvim.type.Iter> = self;
		return __unique(self, key);
	}

}