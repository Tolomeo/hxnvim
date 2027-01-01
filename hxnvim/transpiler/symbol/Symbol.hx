package hxnvim.transpiler.symbol;

enum LiteralType {
	Unknown;
	Any;
	Boolean;
	AnyFunction;
	Integer;
	UserData;
	LightUserData;
	Nil;
	Void;
	Number;
	Str;
	AnyTable;
	Optional(type:LiteralType);
	Union(types:Array<LiteralType>);
	Array(itemsType:LiteralType);
	Function(signature:Signature);
	Multireturn(types:Array<LiteralType>);
	Table(key:LiteralType, value:LiteralType);
	TableStructure(fields:Array<{name:String, type:LiteralType}>);
	NumericLiteral(value:String);
	StringLiteral(value:String);
	BooleanLiteral(value:String);
	TypeParamReference(name:String);
	TypeGenericReference(type:LiteralType, params:Array<LiteralType>);
	TypeReference(name:String);
	// TODO: REMOVE
	// ModuleReference(name:String);
	HelperReference(name:String, ?params:Array<LiteralType>, ?sub:String);
	Rest(type:LiteralType);
}

// TODO: remove overload; add protected and package
enum SymbolAccess {
	Private;
	Overload;
}

enum SymbolMeta {
	Method;
	Deprecated;
	Native(name:String);
	StructInit;
	Optional;
}

typedef Variable = {
	name:String,
	doc:String,
	meta:Array<SymbolMeta>,
	access:Array<SymbolAccess>,
	type:LiteralType,
}

typedef Param = {
	name:String,
	constraints:Array<LiteralType>,
	defaultType:LiteralType
}

typedef Arg = {
	name:String,
	type:LiteralType,
	opt:Bool
};

typedef Return = LiteralType;

typedef Signature = {
	params:Array<Param>,
	args:Array<Arg>,
	ret:LiteralType,
}

typedef Function = {
	name:String,
	doc:String,
	meta:Array<SymbolMeta>,
	access:Array<SymbolAccess>,
	type:Signature,
	overloads:Array<Signature>
}

enum TableField {
	Property(symbol:Variable);
	Method(symbol:Function);
}

typedef Table = {
	name:String,
	doc:String,
	meta:Array<SymbolMeta>,
	access:Array<SymbolAccess>,
	fields:Array<TableField>,
	params:Array<Param>,
}

typedef Alias = {
	name:String,
	type:LiteralType,
	params:Array<Param>,
}

typedef EnumeratorField = {
	doc:String,
	value:String,
}

typedef Enumerator = {
	name:String,
	doc:String,
	meta:Array<SymbolMeta>,
	type:LiteralType,
	fields:Map<String, EnumeratorField>
}

enum Symbol {
	TableSymbol(table:Table);
	AliasSymbol(alias:Alias);
	EnumeratorSymbol(enumerator:Enumerator);
}
