package nvim.type.vim.pack.keyset;

@:structInit class Del {
	/**
		Whether to allow deleting an active plugin. Default `false`.
	**/
	@:optional
	extern public var force : Null<Bool>;

}