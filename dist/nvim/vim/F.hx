package nvim.vim;

@:native("vim.F") extern class F {
	/**
		 Returns the first argument which is not nil.
		
		 If all arguments are nil, returns nil.
		
		 Examples:
		
		 ```lua
		 local a = nil
		 local b = nil
		 local c = 42
		 local d = true
		 assert(vim.F.if_nil(a, b, c, d) == 42)
		 ```
	**/
	static function if_nil<T>(___:haxe.Rest<T>):T;

	/**
		 Wrap a function to return nil if it fails, otherwise the value
	**/
	static function nil_wrap(fn:Any):(___:haxe.Rest<Dynamic>) -> Dynamic;

	/**
		 Nil pcall.
	**/
	static function npcall<T>(fn:(___:haxe.Rest<Any>) -> T, ___:haxe.Rest<Null<T>>):T;

	/**
		 Use in combination with pcall
	**/
	static function ok_or_nil(status:Any, ___:haxe.Rest<Dynamic>):Null<Dynamic>;

	/**
		 like {...} except preserve the length explicitly
	**/
	static function pack_len(___:haxe.Rest<Dynamic>):lua.Table.AnyTable;

	@:native("unpack_len")
	private static function __unpack_len(t:Any):nvim.helper.Multireturn<Dynamic, Dynamic, Dynamic, Dynamic, Dynamic, Dynamic>;

	/**
		 like unpack() but use the length set by F.pack_len if present
	**/
	inline static function unpack_len(t:Any):nvim.helper.Multireturn.Return6<Dynamic, Dynamic, Dynamic, Dynamic, Dynamic, Dynamic> {
		return __unpack_len(t);
	}

}