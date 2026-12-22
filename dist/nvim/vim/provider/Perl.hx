package nvim.vim.provider;

@:native("vim.provider.perl") extern class Perl {
	static function call(method:Any, args:Any):Void;

	@:native("detect")
	private static function __detect():nvim.helper.Multireturn<Null<String>, Null<String>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		@*return* `path` — to detected perl, if any; nil if not found
		
		@*return* `error` — message if perl can't be detected; nil if success
	**/
	inline static function detect():nvim.helper.Multireturn.Return2<Null<String>, Null<String>> {
		return __detect();
	}

	static function require(host:Any, prog:Any):Dynamic;

	static function start():Dynamic;

}