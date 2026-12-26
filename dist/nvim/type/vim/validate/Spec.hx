package nvim.type.vim.validate;

/**
	 @nodoc
**/
@:structInit class Spec {
	/**
		Argument value
	**/
	extern public var 1 : Any;

	/**
		Argument validator
	**/
	extern public var 2 : nvim.type.vim.validate.Validator;

	/**
		Optional flag or error message
	**/
	@:optional
	extern public var 3 : Null<haxe.extern.EitherType<Bool, String>>;

}