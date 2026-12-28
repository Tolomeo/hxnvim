package nvim.type.vim;

@:structInit class Version {
	extern public var build : Null<String>;

	extern public var major : Float;

	extern public var minor : Float;

	extern public var patch : Float;

	extern public var prerelease : Null<String>;

}