package nvim.type.vim.treesitter.languagetree;

@:structInit class InjectionElem {
	extern public var combined : Bool;

	extern public var regions : lua.Table<Int, lua.Table<Int, nvim.type.Range6>>;

}