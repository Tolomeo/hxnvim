package nvim.vim;

@:native("vim.base64") extern class Base64 {
	/**
		 Decode a Base64 encoded string.
		
		@*param* `str` — Base64 encoded string
		
		@*return* — : Decoded string
	**/
	static function decode(str:String):String;

	/**
		 Encode {str} using Base64.
		
		@*param* `str` — String to encode
		
		@*return* — : Encoded string
	**/
	static function encode(str:String):String;

}