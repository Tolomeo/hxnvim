package nvim.type.vim.pack;

@:structInit class Spec {
	/**
		Arbitrary data associated with a plugin.
	**/
	@:optional
	extern public var data : Null<Any>;

	/**
		
		 Name of plugin. Will be used as directory name. Default: `src` repository name.
	**/
	@:optional
	extern public var name : Null<String>;

	/**
		
		 URI from which to install and pull updates. Any format supported by `git clone` is allowed.
	**/
	extern public var src : String;

	/**
		
		 Version to use for install and updates. Can be:
		 - `nil` (no value, default) to use repository's default branch (usually `main` or `master`).
		 - String to use specific branch, tag, or commit hash.
		 - Output of |vim.version.range()| to install the greatest/last semver tag
		   inside the version constraint.
	**/
	@:optional
	extern public var version : Null<haxe.extern.EitherType<String, nvim.type.vim.VersionRange>>;

}