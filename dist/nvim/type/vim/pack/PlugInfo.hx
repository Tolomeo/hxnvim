package nvim.type.vim.pack;

@:structInit class PlugInfo {
	/**
		The latest error when working on plugin. If non-empty,
	**/
	extern public var err : String;

	/**
		Whether plugin was successfully installed.
	**/
	@:optional
	extern public var installed : Null<Bool>;

	/**
		Git hash of HEAD.
	**/
	@:optional
	extern public var sha_head : Null<String>;

	/**
		Git hash of `version_ref`.
	**/
	@:optional
	extern public var sha_target : Null<String>;

	/**
		Details about the update:: changelog if HEAD
	**/
	@:optional
	extern public var update_details : Null<String>;

	/**
		Resolved version as Git reference (if different
	**/
	@:optional
	extern public var version_ref : Null<String>;

	/**
		`spec.version` with resolved version range.
	**/
	@:optional
	extern public var version_str : Null<String>;

}