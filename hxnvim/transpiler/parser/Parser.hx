package hxnvim.transpiler.parser;

import hxnvim.target.Target.TargetType;
import haxe.Exception;

using hxnvim.common.ArrayTools;
using hxnvim.common.StringTools;
using hxnvim.common.MapTools;
using hxnvim.common.NullTools;

import hxnvim.common.Json;
import hxnvim.transpiler.State;
import hxnvim.transpiler.Transpiler;
import hxnvim.transpiler.symbol.Symbol;
import hxnvim.transpiler.parser.Symbol;
import hxnvim.transpiler.parser.Metadata;

abstract class Parser {
	final symbol:Json;
	final transpileChild:TranspileChild;

	public function new(symbol:Json, handleChild:TranspileChild) {
		this.symbol = symbol;
		this.transpileChild = handleChild;
	}

	public function parse() {
		final symbol = this.symbol;
		final name = State.consume(v -> v.output.name);
		final doc = symbol.select('documentation').string().split("\n").toDoc();

		final metaParser = new MetaParser(symbol.select('meta'));
		final access = metaParser.parseAccess();
		final meta = metaParser.parseMeta();

		final kind = symbol.select('kind').string();

		return switch (kind) {
			case "class":
				final clssParams = symbol.select('generics').array();
				final clss = new TableSymbolParser(name, doc, meta, access, symbol, clssParams, this.transpileChild).parse();
				Symbol.TableSymbol(clss);

			case "alias":
				final aliasType = symbol.select('infer', 'type');
				final aliasParams = symbol.select('generics').array();
				final alias = new AliasSymbolParser(name, doc, meta, access, aliasType, aliasParams).parse();
				Symbol.AliasSymbol(alias);

			case "enumerator":
				final enumerator = new EnumeratorSymbolParser(name, doc, meta, access, symbol).parse();
				Symbol.EnumeratorSymbol(enumerator);

			case k:
				final type = symbol.select('infer', 'type');

				switch (type.select('kind').string()) {
					case "table":
						final symbol = new TableSymbolParser(name, doc, meta, access, type, [], this.transpileChild).parse();
						Symbol.TableSymbol(symbol);

					case "typereference", "union", "unknown", "function", "builtin", "stringliteral", "numericliteral", "array":
						final symbol = new AliasSymbolParser(name, doc, meta, access, type, []).parse();
						Symbol.AliasSymbol(symbol);

					case u: throw new Exception('Error parsing ${name}: ${u} not implemented');
				}
		}
	}
}

class NamespaceModuleParser extends Parser {
	override public function new(symbol:Json, transpileChild:TranspileChild) {
		super(symbol, (childName:String, child:Json, ?childType:TargetType) -> transpileChild(childName, child, childType.or(TargetType.Module)));
	}
}

class ModuleParser extends Parser {}
class AnnotationModuleParser extends Parser {}
