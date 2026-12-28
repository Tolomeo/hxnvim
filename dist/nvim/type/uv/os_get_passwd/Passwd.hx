package nvim.type.uv.os_get_passwd;

@:structInit class Passwd {
	/**
		
		 (nil on Windows)
	**/
	extern public var gid : Null<Int>;

	extern public var homedir : String;

	/**
		
		 (nil on Windows)
	**/
	extern public var shell : Null<String>;

	/**
		
		 (nil on Windows)
	**/
	extern public var uid : Null<Int>;

	extern public var username : String;

}