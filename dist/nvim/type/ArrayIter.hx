package nvim.type;

/**
	 Special case implementations for iterators on list tables.
**/
@:structInit class ArrayIter {
	/**
		Index to the front of a table iterator
	**/
	extern public var _head : Float;

	/**
		The underlying function that returns the next value(s) from the source.
	**/
	@:luaDotMethod
	extern public function _next():Dynamic;

	extern public var _peeked : Any;

	/**
		Underlying table data
	**/
	extern public var _table : lua.Table.AnyTable;

	/**
		Index to the end of a table iterator (exclusive)
	**/
	extern public var _tail : Float;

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

	extern private function each(f:(___:haxe.Rest<Any>) -> Dynamic):Dynamic;

	extern private function enumerate():nvim.type.ArrayIter;

	extern private function filter(f:(___:haxe.Rest<Any>) -> Bool):nvim.type.ArrayIter;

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

	extern private function flatten(depth:Float):nvim.type.ArrayIter;

	extern private function fold(init:Dynamic, f:(acc:A, ___:haxe.Rest<Any>) -> A):Dynamic;

	/**
		 Collect the iterator into a delimited string.
		
		 Each element in the iterator is joined into a string separated by {delim}.
		
		 Consumes the iterator.
		
		 @since 12
		
		@*param* `delim` — Delimiter
	**/
	extern public function join(delim:String):String;

	extern private function last():Null<Dynamic>;

	extern private function map(f:(___:haxe.Rest<Any>) -> Any):nvim.type.ArrayIter;

	@:luaDotMethod
	@:native("new")
	private extern function __new_(t:lua.Table.AnyTable):nvim.type.Iter;

	/**
		 Create a new ArrayIter
		
		@*param* `t` — Array-like table. Caller guarantees that this table is a valid array. Can have
		
		               holes (nil values).
	**/
	inline private function new_(t:lua.Table.AnyTable):nvim.type.Iter {
		final t:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = t;
		return __new_(t);
	}

	@:native("next")
	private extern function __next():nvim.helper.Multireturn<Dynamic, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>>;

	inline private function next():nvim.helper.Multireturn.Return6<Dynamic, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>> {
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

	extern private function peek():Dynamic;

	/**
		 @nodoc
	**/
	extern public function pop():Dynamic;

	extern private function rev():nvim.type.ArrayIter;

	@:native("rfind")
	private extern function __rfind(f:Any):nvim.helper.Multireturn<Dynamic, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>>;

	inline private function rfind(f:Any):nvim.helper.Multireturn.Return6<Dynamic, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>> {
		return __rfind(f);
	}

	extern public function rpeek():Dynamic;

	extern private function rskip(n:Float):nvim.type.ArrayIter;

	extern private function skip(n:haxe.extern.EitherType<Int, (___:haxe.Rest<Any>) -> Bool>):nvim.type.ArrayIter;

	extern private function slice(first:Float, last:Float):nvim.type.ArrayIter;

	extern private function take(n:haxe.extern.EitherType<Int, (___:haxe.Rest<Any>) -> Bool>):nvim.type.ArrayIter;

	extern private function totable():lua.Table.AnyTable;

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