package nvim.type;

/**
	 Special case implementations for iterators on list tables.
**/
@:structInit class ArrayIter {
	@:native("__call")
	@:luaDotMethod
	private extern function ____call(self:nvim.type.ArrayIter):nvim.helper.Multireturn<Dynamic, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>>;

	inline public function __call(self:nvim.type.ArrayIter):nvim.helper.Multireturn.Return6<Dynamic, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.ArrayIter> = self;
		return ____call(self);
	}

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
	private extern function __each(self:nvim.type.ArrayIter, f:(___:haxe.Rest<Any>) -> Dynamic):Dynamic;

	inline private function each(self:nvim.type.ArrayIter, f:(___:haxe.Rest<Any>) -> Dynamic):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.ArrayIter> = self;
		return __each(self, f);
	}

	@:native("enumerate")
	private extern function __enumerate(self:nvim.type.ArrayIter):nvim.type.ArrayIter;

	inline private function enumerate(self:nvim.type.ArrayIter):nvim.type.ArrayIter {
		final self:nvim.helper.Native.LuaObject<nvim.type.ArrayIter> = self;
		return __enumerate(self);
	}

	@:native("filter")
	private extern function __filter(self:nvim.type.ArrayIter, f:(___:haxe.Rest<Any>) -> Bool):nvim.type.ArrayIter;

	inline private function filter(self:nvim.type.ArrayIter, f:(___:haxe.Rest<Any>) -> Bool):nvim.type.ArrayIter {
		final self:nvim.helper.Native.LuaObject<nvim.type.ArrayIter> = self;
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
	private extern function __flatten(self:nvim.type.ArrayIter, depth:Float):nvim.type.ArrayIter;

	inline private function flatten(self:nvim.type.ArrayIter, depth:Float):nvim.type.ArrayIter {
		final self:nvim.helper.Native.LuaObject<nvim.type.ArrayIter> = self;
		return __flatten(self, depth);
	}

	@:native("fold")
	private extern function __fold(self:nvim.type.ArrayIter, init:Dynamic, f:(acc:A, ___:haxe.Rest<Any>) -> A):Dynamic;

	inline private function fold(self:nvim.type.ArrayIter, init:Dynamic, f:(acc:A, ___:haxe.Rest<Any>) -> A):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.ArrayIter> = self;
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
	private extern function __last(self:nvim.type.ArrayIter):Null<Dynamic>;

	inline private function last(self:nvim.type.ArrayIter):Null<Dynamic> {
		final self:nvim.helper.Native.LuaObject<nvim.type.ArrayIter> = self;
		return __last(self);
	}

	@:native("map")
	private extern function __map(self:nvim.type.ArrayIter, f:(___:haxe.Rest<Any>) -> Any):nvim.type.ArrayIter;

	inline private function map(self:nvim.type.ArrayIter, f:(___:haxe.Rest<Any>) -> Any):nvim.type.ArrayIter {
		final self:nvim.helper.Native.LuaObject<nvim.type.ArrayIter> = self;
		return __map(self, f);
	}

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
	private extern function __next(self:nvim.type.ArrayIter):nvim.helper.Multireturn<Dynamic, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>>;

	inline private function next(self:nvim.type.ArrayIter):nvim.helper.Multireturn.Return6<Dynamic, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.ArrayIter> = self;
		return __next(self);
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
	private extern function __peek(self:nvim.type.ArrayIter):Dynamic;

	inline private function peek(self:nvim.type.ArrayIter):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.ArrayIter> = self;
		return __peek(self);
	}

	@:native("pop")
	private extern function __pop(self:nvim.type.ArrayIter):Dynamic;

	/**
		 @nodoc
	**/
	inline public function pop(self:nvim.type.ArrayIter):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.ArrayIter> = self;
		return __pop(self);
	}

	@:native("rev")
	private extern function __rev(self:nvim.type.ArrayIter):nvim.type.ArrayIter;

	inline private function rev(self:nvim.type.ArrayIter):nvim.type.ArrayIter {
		final self:nvim.helper.Native.LuaObject<nvim.type.ArrayIter> = self;
		return __rev(self);
	}

	@:native("rfind")
	private extern function __rfind(self:nvim.type.ArrayIter, f:Any):nvim.helper.Multireturn<Dynamic, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>>;

	inline private function rfind(self:nvim.type.ArrayIter, f:Any):nvim.helper.Multireturn.Return6<Dynamic, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>, Null<Dynamic>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.ArrayIter> = self;
		return __rfind(self, f);
	}

	@:native("rpeek")
	private extern function __rpeek(self:nvim.type.ArrayIter):Dynamic;

	inline public function rpeek(self:nvim.type.ArrayIter):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.ArrayIter> = self;
		return __rpeek(self);
	}

	@:native("rskip")
	private extern function __rskip(self:nvim.type.ArrayIter, n:Float):nvim.type.ArrayIter;

	inline private function rskip(self:nvim.type.ArrayIter, n:Float):nvim.type.ArrayIter {
		final self:nvim.helper.Native.LuaObject<nvim.type.ArrayIter> = self;
		return __rskip(self, n);
	}

	@:native("skip")
	private extern function __skip(self:nvim.type.ArrayIter, n:haxe.extern.EitherType<Int, (___:haxe.Rest<Any>) -> Bool>):nvim.type.ArrayIter;

	inline private function skip(self:nvim.type.ArrayIter, n:haxe.extern.EitherType<Int, (___:haxe.Rest<Any>) -> Bool>):nvim.type.ArrayIter {
		final self:nvim.helper.Native.LuaObject<nvim.type.ArrayIter> = self;
		return __skip(self, n);
	}

	@:native("slice")
	private extern function __slice(self:nvim.type.ArrayIter, first:Float, last:Float):nvim.type.ArrayIter;

	inline private function slice(self:nvim.type.ArrayIter, first:Float, last:Float):nvim.type.ArrayIter {
		final self:nvim.helper.Native.LuaObject<nvim.type.ArrayIter> = self;
		return __slice(self, first, last);
	}

	@:native("take")
	private extern function __take(self:nvim.type.ArrayIter, n:haxe.extern.EitherType<Int, (___:haxe.Rest<Any>) -> Bool>):nvim.type.ArrayIter;

	inline private function take(self:nvim.type.ArrayIter, n:haxe.extern.EitherType<Int, (___:haxe.Rest<Any>) -> Bool>):nvim.type.ArrayIter {
		final self:nvim.helper.Native.LuaObject<nvim.type.ArrayIter> = self;
		return __take(self, n);
	}

	@:native("totable")
	private extern function __totable(self:nvim.type.ArrayIter):lua.Table.AnyTable;

	inline private function totable(self:nvim.type.ArrayIter):lua.Table.AnyTable {
		final self:nvim.helper.Native.LuaObject<nvim.type.ArrayIter> = self;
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