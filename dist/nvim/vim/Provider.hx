package nvim.vim;

@:native("vim.provider") extern class Provider {
	static var perl : nvim.vim.provider.Perl;

	static var python : nvim.vim.provider.Python;

	static var ruby : nvim.vim.provider.Ruby;

}