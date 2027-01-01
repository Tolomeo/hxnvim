package nvim.type.vim.validate;

extern typedef Validator = haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table<Int, String>, (v:Any) -> nvim.helper.Multireturn<Bool, Null<String>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>>>;