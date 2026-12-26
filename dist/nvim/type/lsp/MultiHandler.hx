package nvim.type.lsp;

extern typedef MultiHandler = (results:lua.Table<Int, { @:optional
	var err : Null<nvim.type.lsp.ResponseError>; var result : Any; var context : nvim.type.lsp.HandlerContext; }>, context:nvim.type.lsp.HandlerContext, ?config:lua.Table.AnyTable) -> Dynamic;