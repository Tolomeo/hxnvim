package nvim.type.vim.event.packchangedpre;

@:structInit class Data {
	extern public var active : Bool;

	extern public var kind : String;

	extern public var path : String;

	extern public var spec : nvim.type.vim.pack.Spec;

}