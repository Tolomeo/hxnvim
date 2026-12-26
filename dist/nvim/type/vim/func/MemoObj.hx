package nvim.type.vim.func;

extern typedef MemoObj = {
	var _hash : (___:haxe.Rest<Any>) -> Any;
	@:optional
	var _weak : Null<Bool>;
	var _cache : lua.Table<Any, Dynamic>;
};