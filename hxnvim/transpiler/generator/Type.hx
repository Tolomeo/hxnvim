package hxnvim.transpiler.generator;

import hxnvim.transpiler.generator.Meta.MetaGenerator;
import haxe.Exception;
import haxe.macro.Expr;

using haxe.macro.ComplexTypeTools;
using hxnvim.common.NullTools;
using hxnvim.common.StringTools;
using hxnvim.common.ArrayTools;
using hxnvim.transpiler.symbol.SymbolTools;

import hxnvim.common.Printer;
import hxnvim.target.Target;
import hxnvim.transpiler.symbol.Symbol;

class LiteralTypeGenerator {
	private final origin:LiteralType;

	public function new(origin:LiteralType) {
		this.origin = origin;
	}

	function generateDynamic() {
		return ComplexType.TPath({
			name: "Dynamic",
			params: [],
			pack: []
		});
	}

	function generateAny() {
		return ComplexType.TPath({name: "Any", params: [], pack: []});
	}

	function generateBool() {
		return ComplexType.TPath({name: "Bool", params: [], pack: []});
	}

	function generateFunctionConstraint() {
		return ComplexType.TPath({
			name: "Constraints",
			params: [],
			sub: "Function",
			pack: ["haxe"]
		});
	}

	function generateInt() {
		return ComplexType.TPath({name: "Int", params: [], pack: []});
	}

	function generateUserData() {
		return ComplexType.TPath({name: "UserData", params: [], pack: ["lua"]});
	}

	function generateFile() {
		return ComplexType.TPath({name: "FileHandle", params: [], pack: ["lua"]});
	}

	function generateThread() {
		return ComplexType.TPath({name: "Thread", params: [], pack: ["lua"]});
	}

	function generateVoid() {
		return ComplexType.TPath({name: "Void", params: [], pack: []});
	}

	function generateFloat() {
		return ComplexType.TPath({name: "Float", params: [], pack: []});
	}

	function generateString() {
		return ComplexType.TPath({name: "String", params: [], pack: []});
	}

	function generateArray(type:LiteralType) {
		return ComplexType.TPath({
			name: "Array",
			params: [TypeParam.TPType(new LiteralTypeGenerator(type).generate())],
			pack: []
		});
	}

	function generateAnyTable() {
		return ComplexType.TPath({
			name: "Table",
			params: [],
			sub: "AnyTable",
			pack: ["lua"]
		});
	}

	// No support for exadecimal ints
	// TODO: support exadecimals?
	// No support for scientific notation floats
	// TODO: support scientific notation?
	function generateNumericLiteral(value:String) {
		value = value.trim();

		final eInt = ~/^[+-]?\d+$/;

		if (eInt.match(value)) {
			return this.generateInt();
		}

		final eFloat = ~/^[+-]?\d*\.\d+$/;

		if (eFloat.match(value)) {
			return this.generateFloat();
		}

		throw new Exception("Error parsing numeric literal value: unrecognised format");
	}

	function generateNullable(type:LiteralType) {
		return ComplexType.TPath({
			name: "Null",
			params: [TypeParam.TPType(new LiteralTypeGenerator(type).generate())],
			pack: []
		});
	}

	function generateUnion(types:Array<LiteralType>) {
		function makeUnion(members:Array<ComplexType>) {
			return switch (members.copy()) {
				case [], [_]:
					throw new Exception('Error generating union type out of ${types}');
				case [left, right]:
					ComplexType.TPath({
						name: "EitherType",
						pack: ["haxe", "extern"],
						params: [TypeParam.TPType(left), TypeParam.TPType(right)]
					});
				case m:
					ComplexType.TPath({
						name: "EitherType",
						pack: ["haxe", "extern"],
						params: [TypeParam.TPType(m.shift()), TypeParam.TPType(makeUnion(m))]
					});
			}
		}

		final nonNullableTypes = types.filter((t) -> switch (t) {
			case LiteralType.Nil: false;
			case LiteralType.Void: false;
			case _: true;
		});
		final nonNullableUnion = nonNullableTypes.map(t -> new LiteralTypeGenerator(t).generate());
		final nonNullableUniqueUnion = nonNullableUnion.fold((t:ComplexType, ut:Array<ComplexType>) -> {
			if (!ut.exists((u) -> u.toString() == t.toString())) {
				ut.push(t);
			}
			return ut;
		}, []);
		final type = switch (nonNullableUniqueUnion) {
			case [t]: t;
			case t: makeUnion(t);
		}

		return if (types.length == nonNullableTypes.length) {
			type;
		} else {
			ComplexType.TPath({
				name: "Null",
				params: [TypeParam.TPType(type)],
				pack: []
			});
		}
	}

	function generateFunction(signature:Signature) {
		final args = signature.args.map(argument -> switch (argument.name) {
			case "...": ComplexType.TNamed("___", new LiteralTypeGenerator(LiteralType.Rest(argument.type)).generate());
			case argumentName:
				final type = ComplexType.TNamed(argument.name, new LiteralTypeGenerator(argument.type).generate());
				if (argument.opt) {
					ComplexType.TOptional(type);
				} else {
					type;
				}
		});
		final ret = new LiteralTypeGenerator(signature.ret).generate();

		return ComplexType.TFunction(args, ret);
	}

	function generateRest(type:LiteralType) {
		return ComplexType.TPath({
			name: "Rest",
			pack: ["haxe"],
			params: [TypeParam.TPType(new LiteralTypeGenerator(type).generate())]
		});
	}

	function generateMultireturn(types:Array<LiteralType>) {
		// TODO: support for more returned types
		/* if (types.length > 6) {
			throw new Exception('Error generating multireturn type: too many values in ${types}, the maximum allowed is currently 6');
		}*/
		if (types.length > 6) {
			types.resize(6);
		}

		final nothing = ComplexType.TPath({
			name: "Nothing",
			pack: Target.helperPack(),
			params: []
		});
		final multireturnTypes = types.map(t -> switch (t) {
			case LiteralType.Void: nothing;
			case LiteralType.Nil: nothing;
			case type: new LiteralTypeGenerator(type).generate();
		}).padEnd(6, nothing);

		return ComplexType.TPath({
			name: "Multireturn",
			pack: Target.helperPack(),
			params: multireturnTypes.map(t -> TypeParam.TPType(t))
		});
	}

	function generateTable(key:LiteralType, value:LiteralType) {
		final params = [
			TypeParam.TPType(new LiteralTypeGenerator(key).generate()),
			TypeParam.TPType(new LiteralTypeGenerator(value).generate()),
		];

		return ComplexType.TPath({
			name: "Table",
			pack: ["lua"],
			params: params
		});
	}

	function generateAnonymousStructure(fields:Array<{name:String, type:LiteralType}>) {
		return switch (fields) {
			case []:
				this.generateAnyTable();
			case _:
				final structureFields = fields.map(field -> ({
					name: field.name,
					doc: "",
					kind: FieldType.FVar(new LiteralTypeGenerator(field.type).generate(), null),
					access: [],
					meta: field.type.isNullable() ? [new MetaGenerator("optional").generate()] : [],
					pos: null
				}));
				ComplexType.TAnonymous(structureFields);
		}
	}

	public function generateTypeParamReference(name:String) {
		return ComplexType.TPath({
			name: name,
			params: [],
			pack: []
		});
	}

	public function generateTypeGenericReference(type:LiteralType, arguments:Array<LiteralType>) {
		return switch (type) {
			case LiteralType.AnyTable:
				final key = arguments[0].or(LiteralType.Unknown);
				final value = arguments[1].or(LiteralType.Unknown);
				this.generateTable(key, value);
			case LiteralType.TypeReference(name):
				this.generateTypeReference(name, ...arguments);
			case t:
				throw new Exception('Error generating generic type reference: unsupported base type received <${type}>');
		}
	}

	public function generateTypeReference(reference:String, ...params:LiteralType) {
		final annotationPack = Target.annotationPack();
		final referencePath = reference.split(".");
		final pack = referencePath.initial().map(p -> p.toLowerCase().toIdentifierName());
		final name = referencePath.last().toTypeName();

		return ComplexType.TPath({
			name: name,
			params: params.toArray().map(p -> TypeParam.TPType(new LiteralTypeGenerator(p).generate())),
			pack: annotationPack.concat(pack)
		});
	}

	public function generateModuleReference(reference:String) {
		final modulePack = Target.modulePack();
		final referencePath = reference.split(".");
		final pack = referencePath.initial().map(p -> p.toLowerCase().toIdentifierName());
		final name = referencePath.last().toTypeName();

		return ComplexType.TPath({
			name: name,
			params: [],
			pack: modulePack.concat(pack)
		});
	}

	function generateHelperReference(name:String, ?helperParams:Array<LiteralType>, ?sub:String) {
		return ComplexType.TPath({
			name: name,
			pack: Target.helperPack(),
			params: helperParams.or([]).map(p -> TypeParam.TPType(new LiteralTypeGenerator(p).generate())),
			sub: sub
		});
	}

	public function generate() {
		return switch (this.origin) {
			case LiteralType.Unknown:
				this.generateDynamic();
			case LiteralType.Any:
				this.generateAny();
			case LiteralType.Boolean:
				this.generateBool();
			case LiteralType.AnyFunction:
				this.generateFunctionConstraint();
			case LiteralType.Integer:
				this.generateInt();
			case LiteralType.UserData:
				this.generateUserData();
			case LiteralType.Nil:
				this.generateVoid();
			case LiteralType.Void:
				this.generateVoid();
			case LiteralType.Number:
				this.generateFloat();
			case LiteralType.Str:
				this.generateString();
			case LiteralType.AnyTable:
				this.generateAnyTable();
			case LiteralType.File:
				this.generateFile();
			case LiteralType.Thread:
				this.generateThread();
			case LiteralType.Array(type):
				this.generateArray(type);
			case LiteralType.NumericLiteral(value):
				this.generateNumericLiteral(value);
			case LiteralType.StringLiteral(_):
				this.generateString();
			case LiteralType.BooleanLiteral(_):
				this.generateBool();
			case LiteralType.Optional(type):
				this.generateNullable(type);
			case LiteralType.Union(types):
				this.generateUnion(types);
			case LiteralType.Function(signature):
				this.generateFunction(signature);
			case LiteralType.Rest(type):
				this.generateRest(type);
			case LiteralType.Multireturn(types):
				this.generateMultireturn(types);
			case LiteralType.Table(key, value):
				this.generateTable(key, value);
			case LiteralType.TableStructure(fields):
				this.generateAnonymousStructure(fields);
			case LiteralType.TypeParamReference(name):
				this.generateTypeParamReference(name);
			case LiteralType.TypeGenericReference(type, params):
				this.generateTypeGenericReference(type, params);
			case LiteralType.TypeReference(name):
				this.generateTypeReference(name);
			case LiteralType.ModuleReference(name):
				this.generateModuleReference(name);
			case LiteralType.HelperReference(name, params, sub):
				this.generateHelperReference(name, params, sub);
			case _: throw new Exception('Error generating type string: unimplemented type ${this.origin}');
		}
	}

	public function generateAsString() {
		return new Printer().printComplexType(this.generate());
	}
}
