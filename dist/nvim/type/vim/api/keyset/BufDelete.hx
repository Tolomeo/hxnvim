package nvim.type.vim.api.keyset;

@:structInit class BufDelete {
	@:optional
	extern public var force : Null<Bool>;

	@:optional
	extern public var unload : Null<Bool>;

}