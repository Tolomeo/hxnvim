package nvim.vim.provider;

@:native("vim.provider.ruby") extern class Ruby {
	static function call(method:Any, args:Any):Void;

	@:native("detect")
	private static function __detect():nvim.helper.Multireturn<String, String, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	inline static function detect():nvim.helper.Multireturn.Return2<String, String> {
		return __detect();
	}

	static function require(host:Any):Dynamic;

	static function start(plugin_path:Any):Dynamic;

}