package nvim.type.vim.fn.getbufinfo.ret;

@:structInit class Item {
	extern public var bufnr : Int;

	extern public var changed : Int;

	extern public var changedtick : Int;

	extern public var hidden : Int;

	extern public var lastused : Int;

	extern public var linecount : Int;

	extern public var listed : Int;

	extern public var lnum : Int;

	extern public var loaded : Int;

	extern public var name : String;

	extern public var signs : lua.Table<Int, nvim.type.vim.fn.Sign>;

	extern public var variables : lua.Table<String, Any>;

	extern public var windows : lua.Table<Int, Int>;

}