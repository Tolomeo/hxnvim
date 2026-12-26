package nvim.type.vim.diagnostic;

@:structInit class SeveritySort {
	@:optional
	extern public var reverse : Null<Bool>;

}

@:structInit class OptsResolved {
	extern public var float : nvim.type.vim.diagnostic.opts.Float;

	extern public var severity_sort : SeveritySort;

	extern public var signs : nvim.type.vim.diagnostic.opts.Signs;

	extern public var underline : nvim.type.vim.diagnostic.opts.Underline;

	extern public var update_in_insert : Bool;

	extern public var virtual_lines : nvim.type.vim.diagnostic.opts.VirtualLines;

	extern public var virtual_text : nvim.type.vim.diagnostic.opts.VirtualText;

}