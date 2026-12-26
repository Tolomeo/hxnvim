package nvim.type.uv.fs_statfs;

@:structInit class Result {
	extern public var bavail : Int;

	extern public var bfree : Int;

	extern public var blocks : Int;

	extern public var bsize : Int;

	extern public var ffree : Int;

	extern public var files : Int;

	@:optional
	extern public var frsize : Null<Int>;

	extern public var type : Int;

}