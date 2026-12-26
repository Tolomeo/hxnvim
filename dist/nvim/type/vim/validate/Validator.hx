package nvim.type.vim.validate;

extern typedef Validator = haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table<Int, haxe.extern.EitherType<String, nvim.type.Type>>, haxe.extern.EitherType<(v:Any) -> nvim.helper.Multireturn<Bool, Null<String>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>, nvim.type.Type>>>;