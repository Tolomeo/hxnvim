package nvim.type.vim._core;

@:structInit class Stringbuffer {
	/**
		 Efficiently peak at the first `n` characters of the buffer.
	**/
	extern private function _peak(n:Int):String;

	extern private var buf : lua.Table<Int, String>;

	extern public function get(?n:Int):String;

	/**
		absolute length of the `buf`
	**/
	extern private var len : Int;

	extern public function put(chunk:String):nvim.type.vim._core.Stringbuffer;

	extern public function reset():nvim.type.vim._core.Stringbuffer;

	extern public function set(str:String):nvim.type.vim._core.Stringbuffer;

	extern public function skip(n:Int):nvim.type.vim._core.Stringbuffer;

	extern private var skip_ptr : Int;

	extern public function tostring():String;

}