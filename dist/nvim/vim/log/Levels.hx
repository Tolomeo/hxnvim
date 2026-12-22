package nvim.vim.log;

@:native("vim.log.levels") extern class Levels {
	static var TRACE : nvim.type.vim.log.Levels;

	static var DEBUG : nvim.type.vim.log.Levels;

	static var INFO : nvim.type.vim.log.Levels;

	static var WARN : nvim.type.vim.log.Levels;

	static var ERROR : nvim.type.vim.log.Levels;

	static var OFF : nvim.type.vim.log.Levels;

}