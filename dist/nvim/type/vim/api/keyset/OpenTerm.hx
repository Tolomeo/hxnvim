package nvim.type.vim.api.keyset;

@:structInit class OpenTerm {
	@:optional
	extern public var force_crlf : Null<Bool>;

	@:optional
	extern public var on_input : Null<(_:String, term:Int, bufnr:Int, data:Any) -> Dynamic>;

}