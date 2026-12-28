package nvim.type.vim.treesitter.dev;

@:structInit class TSTreeView {
	/**
		 Write the contents of this View into {bufnr}.
		
		 Calling this function computes the text that is displayed for each node.
		
		@*param* `buf` — Buffer number to write into.
	**/
	extern private function draw(buf:Int):Dynamic;

	/**
		 Get node {i} from this View.
		
		 The node number is dependent on whether or not anonymous nodes are displayed.
		
		@*param* `i` — Node number to get
	**/
	extern private function get(i:Int):Null<nvim.type.vim.treesitter.dev.Node>;

	@:native("iter")
	private extern function __iter():nvim.helper.Multireturn<() -> nvim.helper.Multireturn<Int, nvim.type.vim.treesitter.dev.Node, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>, lua.Table.AnyTable, Int, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Iterate over all of the nodes in this View.
		
		@*return* `Iterator` — over all nodes in this View
		
		@*return*
		
		@*return*
	**/
	inline private function iter():nvim.helper.Multireturn.Return3<() -> nvim.helper.Multireturn<Int, nvim.type.vim.treesitter.dev.Node, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>, lua.Table.AnyTable, Int> {
		return __iter();
	}

	extern public var named : lua.Table<Int, nvim.type.vim.treesitter.dev.Node>;

	@:native("new")
	private extern function __new_(buf:Int, ?lang:Null<String>):nvim.helper.Multireturn<Null<nvim.type.vim.treesitter.dev.TSTreeView>, Null<String>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Create a new treesitter view.
		
		@*param* `buf` — Source buffer number
		
		@*param* `lang` — Language of source buffer
		
		
		@*return*
		
		@*return* `Error` — message, if any
	**/
	inline private function new_(buf:Int, ?lang:Null<String>):nvim.helper.Multireturn.Return2<Null<nvim.type.vim.treesitter.dev.TSTreeView>, Null<String>> {
		return __new_(buf, lang);
	}

	extern public var nodes : lua.Table<Int, nvim.type.vim.treesitter.dev.Node>;

	/**
		API namespace
	**/
	extern public var ns : Int;

	extern public var opts : nvim.type.vim.treesitter.dev.TSTreeViewOpts;

}