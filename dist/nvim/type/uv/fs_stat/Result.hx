package nvim.type.uv.fs_stat;

@:structInit class Result {
	extern public var atime : nvim.type.uv.fs_stat.result.Time;

	extern public var birthtime : nvim.type.uv.fs_stat.result.Time;

	extern public var blksize : Int;

	extern public var blocks : Int;

	extern public var ctime : nvim.type.uv.fs_stat.result.Time;

	extern public var dev : Int;

	extern public var flags : Int;

	extern public var gen : Int;

	extern public var gid : Int;

	extern public var ino : Int;

	extern public var mode : Int;

	extern public var mtime : nvim.type.uv.fs_stat.result.Time;

	extern public var nlink : Int;

	extern public var rdev : Int;

	extern public var size : Int;

	extern public var type : String;

	extern public var uid : Int;

}