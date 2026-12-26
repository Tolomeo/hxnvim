package nvim.type.vim.pack;

extern typedef SpecResolved = {
	var src : String;
	var name : String;
	@:optional
	var version : Null<haxe.extern.EitherType<String, nvim.type.vim.VersionRange>>;
	var data : Any;
};