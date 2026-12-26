package nvim.type.vim.api.keyset;

@:structInit class EvalStatusline {
	@:optional
	extern public var fillchar : Null<String>;

	@:optional
	extern public var highlights : Null<Bool>;

	@:optional
	extern public var maxwidth : Null<Int>;

	@:optional
	extern public var use_statuscol_lnum : Null<Int>;

	@:optional
	extern public var use_tabline : Null<Bool>;

	@:optional
	extern public var use_winbar : Null<Bool>;

	@:optional
	extern public var winid : Null<Int>;

}