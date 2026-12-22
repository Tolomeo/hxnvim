package nvim.vim;

/**
	 There are things which have special rules in vim._init_packages
	 for legacy reasons (uri) or for performance (_inspector).
	 most new things should go into a submodule namespace ( vim.foobar.do_thing() )
**/
@:native("vim._extra") extern class Extra {
	static var inspect_pos : Bool;

	static var show_pos : Bool;

	static var uri_from_bufnr : Bool;

	static var uri_from_fname : Bool;

	static var uri_to_bufnr : Bool;

	static var uri_to_fname : Bool;

}