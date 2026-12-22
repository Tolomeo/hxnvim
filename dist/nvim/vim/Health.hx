package nvim.vim;

@:native("vim.health") extern class Health {
	/**
		 Runs the specified healthchecks.
		 Runs all discovered healthchecks if plugin_names is empty.
		
		@*param* `mods` — command modifiers that affect splitting a window.
		
		@*param* `plugin_names` — glob of plugin names, split on whitespace. For example, using
		
		                            `:checkhealth vim.* nvim` will healthcheck `vim.lsp`, `vim.treesitter`
		                            and `nvim` modules.
	**/
	static function _check(mods:String, plugin_names:String):Dynamic;

	/**
		 :checkhealth completion function used by cmdexpand.c get_healthcheck_names()
	**/
	static function _complete():lua.Table<Int, String>;

	/**
		 Reports an error.
		
		@*param* `...` — Optional advice
	**/
	static function error(msg:String, ___:haxe.Rest<haxe.extern.EitherType<String, lua.Table<Int, String>>>):Dynamic;

	/**
		 Reports an informational message.
	**/
	static function info(msg:String):Dynamic;

	/**
		 Reports a "success" message.
	**/
	static function ok(msg:String):Dynamic;

	/**
		 Starts a new report. Most plugins should call this only once, but if
		 you want different sections to appear in your report, call this once
		 per section.
	**/
	static function start(name:String):Dynamic;

	/**
		 Reports a warning.
		
		@*param* `...` — Optional advice
	**/
	static function warn(msg:String, ___:haxe.Rest<haxe.extern.EitherType<String, lua.Table<Int, String>>>):Dynamic;

}