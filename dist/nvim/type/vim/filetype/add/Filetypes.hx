package nvim.type.vim.filetype.add;

@:structInit class Filetypes {
	@:optional
	extern public var extension : Null<nvim.type.vim.filetype.Mapping>;

	@:optional
	extern public var filename : Null<nvim.type.vim.filetype.Mapping>;

	/**
		 @inlinedoc
	**/
	@:optional
	extern public var pattern : Null<nvim.type.vim.filetype.Mapping>;

}