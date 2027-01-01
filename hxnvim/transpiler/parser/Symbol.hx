package hxnvim.transpiler.parser;

import haxe.Exception;

using hxnvim.common.ArrayTools;
using hxnvim.common.DynamicTools;
using hxnvim.common.NullTools;
using hxnvim.common.StringTools;
using hxnvim.transpiler.symbol.SymbolTools;

import hxnvim.common.Json;
import hxnvim.transpiler.State;
import hxnvim.transpiler.Transpiler;
import hxnvim.transpiler.symbol.Symbol;
import hxnvim.transpiler.parser.Type;
import hxnvim.transpiler.parser.Metadata;

private class SymbolParser {
	private final name:String;
	private final doc:String;
	private final meta:Array<SymbolMeta>;
	private final access:Array<SymbolAccess>;
	private final origin:Json;

	public function new(name:String, doc:String, meta:Array<SymbolMeta>, access:Array<SymbolAccess>, origin:Json) {
		this.name = name;
		this.doc = doc;
		this.meta = meta;
		this.access = access;
		this.origin = origin;
	}
}

class FunctionSymbolParser extends SymbolParser {
	function parseParams(params:Array<Json>) {
		return params.map(param -> {
			final name = param.select('name').string();
			final constraints = param.select('constraints').array().map(constraintJson -> new LiteralTypeParser(constraintJson.select("type")).parse());
			// TODO: default param type support
			final defaultType = LiteralType.Unknown;

			return {
				name: name,
				constraints: constraints,
				defaultType: defaultType
			}
		});
	}

	function parseOverloads(overloads:Array<Json>) {
		return overloads.map(o -> {
			final overloadType:Dynamic = o.getValue().merge({
				kind: 'function'
			});
			final overloadFile = '${o.pos.file}:${o.pos.min}-${o.pos.max}';
			final overloadJson = Json.fromDynamic(overloadType, overloadFile);
			final functionType = new FunctionTypeParser(overloadJson.select('type')).parse();

			return {
				// TODO: remove params
				params: [],
				args: functionType.args,
				ret: functionType.ret
			};
		});
	}

	public function parse() {
		final params = this.parseParams(this.origin.select('generics').array());
		final functionType = new FunctionTypeParser(this.origin).parse();

		// Removing the "self" receiver argument when the function is a method
		if (this.meta.contains(SymbolMeta.Method)) {
			functionType.args = switch (functionType.args) {
				case []: functionType.args;
				case args: switch (args[0].name) {
						case "self": args.slice(1);
						case n: args;
					}
			}
		}

		final overloads = this.parseOverloads(this.origin.select('overloads').array());

		return {
			name: this.name,
			doc: this.doc,
			meta: this.meta,
			access: this.access,
			type: {
				params: params,
				args: functionType.args,
				ret: functionType.ret,
			},
			overloads: overloads
		};
	}
}

class AliasSymbolParser extends SymbolParser {
	private final params:Array<Json>;

	override public function new(name:String, doc:String, meta:Array<SymbolMeta>, access:Array<SymbolAccess>, origin:Json, params:Array<Json>) {
		super(name, doc, meta, access, origin);
		this.params = params;
	}

	public function parse() {
		final params = this.params.map(param -> ({
			name: param.select('name').string(),
			constraints: param.select('constraints').array().map(constraint -> new LiteralTypeParser(constraint.select('type')).parse()),
			// TODO: default param type support
			defaultType: LiteralType.Unknown
		}));

		return {
			name: this.name,
			doc: this.doc,
			meta: this.meta,
			access: this.access,
			params: params,
			type: new LiteralTypeParser(this.origin).parse()
		}
	}
}

class EnumeratorSymbolParser extends SymbolParser {
	public function parse() {
		final fieldsJson = this.origin.select('fields').array();
		final type = switch (fieldsJson) {
			case []: throw new Exception('Error parsing enumerator "${name}": empty fields');
			case _: new LiteralTypeParser((fieldsJson[0].select('type'))).parse();
		}
		final fields = fieldsJson.fold((field:Json, _fields:Map<String, EnumeratorField>) -> {
			final fieldName = field.select('name').string().toTypeName();
			final fieldDoc = field.select('documentation').string().split("\n").toDoc();
			final fieldValue = field.select('value').string();

			_fields.set(fieldName, {doc: fieldDoc, value: fieldValue});

			return _fields;
		}, []);

		return {
			name: name,
			doc: doc,
			meta: meta,
			type: type,
			fields: fields
		}
	}
}

class TableSymbolParser extends SymbolParser {
	private final params:Array<Json>;
	final transpileChild:TranspileChild;

	override public function new(name:String, doc:String, meta:Array<SymbolMeta>, access:Array<SymbolAccess>, origin:Json, params:Array<Json>,
			transpileChild:TranspileChild) {
		super(name, doc, meta, access, origin);
		this.params = params;
		this.transpileChild = transpileChild;
	}

	function parseField(name:String, doc:String, meta:Array<SymbolMeta>, access:Array<SymbolAccess>, field:Json) {
		final type = field.select('infer', 'type');

		return switch (type.select('kind').string()) {
			case "table":
				this.transpileChild(name, field);

				final symbol = {
					name: name,
					doc: doc,
					meta: meta,
					access: access,
					type: LiteralType.TypeParamReference(name.toTypeName())
				}
				TableField.Property(symbol);

			case 'function':
				final symbol = new FunctionSymbolParser(name, doc, meta, access, type).parse();
				TableField.Method(symbol);

			case 'unknown', 'modulereference', 'typegenericreference', 'typereference', 'builtin', 'union', 'optional', 'array', 'booleanliteral',
				'numericliteral', 'stringliteral':
				final symbol = new AliasSymbolParser(name, doc, meta, access, type, []).parse();
				TableField.Property(symbol);

			case k:
				throw new Exception('Unexpected kind "${k}" received for table "${this.name}" in field "${name}" of type ${type.getValue()}');
		}
	}

	public function parse() {
		final params = this.params.map(param -> ({
			name: param.select('name').string(),
			constraints: param.select('constraints').array().map(constraint -> new LiteralTypeParser(constraint.select('type')).parse()),
			// TODO: default param type support
			defaultType: LiteralType.Unknown
		}));

		final parsedTable = {
			name: this.name,
			doc: this.doc,
			meta: this.meta,
			access: this.access,
			params: params,
			fields: [],
		}

		final fields = this.origin.select('fields').array().filter(fieldJson -> switch (fieldJson.select('kind').string()) {
			case "property": true;
			case "index": false;
			case k: throw new Exception('Unsupported field kind <${k}> received');
		});

		for (fieldJson in fields) {
			final field = switch (State.consume(t -> t.overrides).get(fieldJson.select('name').string())) {
				case null: fieldJson;
				case fieldOverride:
					final fieldValue = fieldJson.getValue();
					final fieldOverrideValue = fieldOverride.eval(["value" => fieldValue]);
					final file = '${fieldJson.pos.file}:${fieldJson.pos.min}-${fieldJson.pos.max}&${fieldOverride}';
					Json.fromDynamic(fieldValue.merge(fieldOverrideValue), file);
			}

			final fieldName = field.select('name').string();

			final fieldDoc = field.select('documentation').string().split("\n").toDoc();

			final metaParser = new MetaParser(field.select('meta'));

			final fieldAccess = metaParser.parseAccess();

			final fieldMeta = metaParser.parseMeta();

			parsedTable.fields.push(this.parseField(fieldName, fieldDoc, fieldMeta, fieldAccess, field));
		}

		return parsedTable;
	}
}
