package nvim.type.vim.api.keyset.cmd;

@:structInit class Mods {
	extern public var browse : Null<Bool>;

	extern public var confirm : Null<Bool>;

	extern public var emsg_silent : Null<Bool>;

	extern public var filter : Null<{ var force : Bool; var pattern : String; }>;

	extern public var hide : Null<Bool>;

	extern public var horizontal : Null<Bool>;

	extern public var keepalt : Null<Bool>;

	extern public var keepjumps : Null<Bool>;

	extern public var keepmarks : Null<Bool>;

	extern public var keeppatterns : Null<Bool>;

	extern public var lockmarks : Null<Bool>;

	extern public var noautocmd : Null<Bool>;

	extern public var noswapfile : Null<Bool>;

	extern public var sandbox : Null<Bool>;

	extern public var silent : Null<Bool>;

	extern public var split : Null<String>;

	extern public var tab : Null<Int>;

	extern public var unsilent : Null<Bool>;

	extern public var verbose : Null<Int>;

	extern public var vertical : Null<Bool>;

}