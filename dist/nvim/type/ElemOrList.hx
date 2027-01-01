package nvim.type;

extern typedef ElemOrList<T=Dynamic> = haxe.extern.EitherType<T, lua.Table<Int, T>>;