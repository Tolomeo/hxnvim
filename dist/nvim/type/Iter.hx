package nvim.type;

@:structInit class Iter {
	/**
		The underlying function that returns the next value(s) from the source.
	**/
	@:luaDotMethod
	extern public function _next():Dynamic;

	extern public var _peeked : Any;

	/**
		 Returns true if all items in the iterator match the given predicate.
		
		@*param* `pred` — Predicate function. Takes all values returned from the previous
		
		                          stage in the pipeline as arguments and returns true if the
		                          predicate matches.
	**/
	extern public function all(pred:(___:haxe.Rest<Any>) -> Bool):Bool;

	/**
		 Returns true if any of the items in the iterator match the given predicate.
		
		@*param* `pred` — Predicate function. Takes all values returned from the previous
		
		                          stage in the pipeline as arguments and returns true if the
		                          predicate matches.
	**/
	extern public function any(pred:(___:haxe.Rest<Any>) -> Bool):Bool;

	/**
		 Calls a function once for each item in the pipeline, draining the iterator.
		
		 For functions with side effects. To modify the values in the iterator, use |Iter:map()|.
		
		@*param* `f` — Function to execute for each item in the pipeline.
		
		                  Takes all of the values returned by the previous stage
		                  in the pipeline as arguments.
	**/
	extern public function each(f:(___:haxe.Rest<Any>) -> Dynamic):Dynamic;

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
	extern public function enumerate():nvim.type.Iter;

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
	extern public function filter(f:(___:haxe.Rest<Any>) -> Bool):nvim.type.Iter;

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
	extern public function find(f:Any):Any;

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
	extern public function flatten(?depth:Float):nvim.type.Iter;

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
	extern public function fold<A>(init:A, f:(acc:A, ___:haxe.Rest<Any>) -> A):A;

	/**
		 Collect the iterator into a delimited string.
		
		 Each element in the iterator is joined into a string separated by {delim}.
		
		 Consumes the iterator.
		
		 @since 12
		
		@*param* `delim` — Delimiter
	**/
	extern public function join(delim:String):String;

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
	extern public function last():Any;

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
	extern public function map(f:(___:haxe.Rest<Any>) -> Any):nvim.type.Iter;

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
	extern public function nth(n:Float):Any;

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
	extern public function peek():Any;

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
	extern public function pop():Any;

	/**
		 Reverses a |list-iterator| pipeline.
		
		 Example:
		
		 ```lua
		
		 local it = vim.iter({ 3, 6, 9, 12 }):rev()
		 it:totable()
		 -- { 12, 9, 6, 3 }
		
		 ```
	**/
	extern public function rev():nvim.type.Iter;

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
	extern public function rfind(f:Any):Any;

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
	extern public function rpeek():Any;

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
	extern public function rskip(n:Float):nvim.type.Iter;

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
	extern public function skip(n:haxe.extern.EitherType<Int, (___:haxe.Rest<Any>) -> Bool>):nvim.type.Iter;

	/**
		 Sets the start and end of a |list-iterator| pipeline.
		
		 Equivalent to `:skip(first - 1):rskip(len - last + 1)`.
		
		 luacheck: no unused args
	**/
	extern public function slice(first:Float, last:Float):nvim.type.Iter;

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
	extern public function take(n:haxe.extern.EitherType<Int, (___:haxe.Rest<Any>) -> Bool>):nvim.type.Iter;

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
	extern public function totable():lua.Table.AnyTable;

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
	extern public function unique(?key:(___:haxe.Rest<Any>) -> Any):nvim.type.Iter;

}