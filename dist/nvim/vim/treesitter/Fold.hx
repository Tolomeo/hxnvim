package nvim.vim.treesitter;

@:native("vim.treesitter._fold") extern class Fold {
	static function foldexpr(?lnum:Null<Int>):String;

}