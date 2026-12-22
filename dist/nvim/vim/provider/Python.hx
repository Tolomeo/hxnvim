package nvim.vim.provider;

@:native("vim.provider.python") extern class Python {
	static function call(method:Any, args:Any):Void;

	@:native("detect_by_module")
	private static function __detect_by_module(module:String):nvim.helper.Multireturn<Null<String>, Null<String>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		@*return* `path` — to detected python, if any; nil if not found
		
		@*return* `error` — message if python can't be detected by {module}; nil if success
	**/
	inline static function detect_by_module(module:String):nvim.helper.Multireturn.Return2<Null<String>, Null<String>> {
		return __detect_by_module(module);
	}

	static function require(host:Any):Dynamic;

	static function start():Dynamic;

}