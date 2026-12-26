package nvim.type.vim.pack;

@:structInit class LockData {
	/**
		Latest recorded revision.
	**/
	extern public var rev : String;

	/**
		Plugin source.
	**/
	extern public var src : String;

	/**
		Plugin `version`, as supplied in `spec`.
	**/
	@:optional
	extern public var version : Null<haxe.extern.EitherType<String, nvim.type.vim.VersionRange>>;

}