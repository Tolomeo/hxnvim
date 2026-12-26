package nvim.type.vim.loader;

extern typedef CacheHash = {
	var mtime : { var nsec : Int; var sec : Int; };
	var size : Int;
	@:optional
	var type : Null<String>;
};