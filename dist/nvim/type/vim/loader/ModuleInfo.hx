package nvim.type.vim.loader;

@:structInit class ModuleInfo {
	/**
		
		 Name of the module
	**/
	extern public var modname : String;

	/**
		 @inlinedoc
		
		 Path of the module
	**/
	extern public var modpath : String;

	/**
		
		 The fs_stat of the module path. Won't be returned for `modname="*"`
	**/
	@:optional
	extern public var stat : Null<nvim.type.uv.fs_stat.Result>;

}