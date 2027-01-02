package nvim.type;

extern typedef ElemOrList<T> = haxe.extern.EitherType<T, lua.Table<Int, T>>;