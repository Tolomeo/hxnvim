package nvim.type.vim.pack.keyset;

@:structInit class Add {
	/**
		Whether to ask user to confirm initial install. Default `true`.
	**/
	@:optional
	extern public var confirm : Null<Bool>;

	/**
		 @inlinedoc
		 Load `plugin/` files and `ftdetect/` scripts. If `false`, works like `:packadd!`.
		 If function, called with plugin data and is fully responsible for loading plugin.
		 Default `false` during |init.lua| sourcing and `true` afterwards.
	**/
	@:optional
	extern public var load : Null<haxe.extern.EitherType<Bool, (plug_data:{ var spec : nvim.type.vim.pack.Spec; var path : String; }) -> Dynamic>>;

}