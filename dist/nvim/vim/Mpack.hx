package nvim.vim;

@:native("vim.mpack") extern class Mpack {
	/**
		 Decodes (or "unpacks") the msgpack-encoded {str} to a Lua object.
	**/
	static function decode(str:String):Any;

	/**
		 Encodes (or "packs") Lua object {obj} as msgpack in a Lua string.
	**/
	static function encode(obj:Any):String;

}