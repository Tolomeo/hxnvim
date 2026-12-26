package nvim.type.vim.version.parse;

@:structInit class Opts {
	/**
		
		 If `true`, no coercion is attempted on input not conforming to semver v2.0.0.
		 If `false`, `parse()` attempts to coerce input such as "1.0", "0-x", "tmux 3.2a" into valid
		 versions.
		 (default: `false`)
	**/
	@:optional
	extern public var strict : Null<Bool>;

}