package nvim.type.vim.api.keyset.cmd;

@:structInit class Mods {
	@:optional
	extern public var browse : Null<Bool>;

	@:optional
	extern public var confirm : Null<Bool>;

	@:optional
	extern public var emsg_silent : Null<Bool>;

	@:optional
	extern public var filter : Null<{ var force : Bool; var pattern : String; }>;

	@:optional
	extern public var hide : Null<Bool>;

	@:optional
	extern public var horizontal : Null<Bool>;

	@:optional
	extern public var keepalt : Null<Bool>;

	@:optional
	extern public var keepjumps : Null<Bool>;

	@:optional
	extern public var keepmarks : Null<Bool>;

	@:optional
	extern public var keeppatterns : Null<Bool>;

	@:optional
	extern public var lockmarks : Null<Bool>;

	@:optional
	extern public var noautocmd : Null<Bool>;

	@:optional
	extern public var noswapfile : Null<Bool>;

	@:optional
	extern public var sandbox : Null<Bool>;

	@:optional
	extern public var silent : Null<Bool>;

	@:optional
	extern public var split : Null<String>;

	@:optional
	extern public var tab : Null<Int>;

	@:optional
	extern public var unsilent : Null<Bool>;

	@:optional
	extern public var verbose : Null<Int>;

	@:optional
	extern public var vertical : Null<Bool>;

}