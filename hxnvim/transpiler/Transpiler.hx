package hxnvim.transpiler;

import haxe.Exception;

using hxnvim.common.DynamicTools;
using hxnvim.common.StringTools;
using hxnvim.common.NullTools;

import hxnvim.Logger;
import hxnvim.common.Json;
import hxnvim.transpiler.State;
import hxnvim.target.Target;
import hxnvim.transpiler.parser.Parser;
import hxnvim.transpiler.generator.Generator;

typedef TranspileChild = (name:String, child:Json, ?targetType:TargetType) -> Void

class Transpiler {
	final target:Target;
	final result:Array<String> = [];

	public function new(target:Target) {
		this.target = target;
	}

	function transpileChildSymbol(childName:String, child:Json, ?childType:TargetType) {
		final transpiledChild = State.fork(target -> {
			childType = childType.or(target.type);
			final childFile = '${target.input.file}:${child.pos.min},${child.pos.max}';
			final childSpec = child.toString();
			return target.createChild(childName, childType, childFile, childSpec);
		}, () -> this.transpileSymbol(child));

		this.result.push(transpiledChild);
	}

	function transpileSymbol(symbol:Json) {
		final currentTarget = State.consume(t -> t);

		Logger.verbose('Transpiling ${currentTarget}');

		final parsed = switch (currentTarget.type) {
			case TargetType.Annotation: new AnnotationModuleParser(symbol, this.transpileChildSymbol).parse();
			case TargetType.Module: new ModuleParser(symbol, this.transpileChildSymbol).parse();
			case TargetType.Namespace: new NamespaceModuleParser(symbol, this.transpileChildSymbol).parse();
			case _: throw new Exception('Error parsing ${currentTarget.file}: unexpected target type received <${currentTarget.output}>');
		}

		return switch (currentTarget.type) {
			case TargetType.Annotation: new AnnotationModuleGenerator(parsed).generate();
			case TargetType.Module: new ModuleGenerator(parsed).generate();
			case TargetType.Namespace: new NamespaceModuleGenerator(parsed).generate();
			case _: throw new Exception('Error generating ${currentTarget.file}: unexpected target type received <${currentTarget.output}>');
		}
	}

	public function transpile() {
		if (this.target.output.pack != "") {
			this.result.push('package ${this.target.output.pack};');
		}

		State.provide(this.target, () -> {
			final inputJson = Json.fromString(this.target.input.spec, this.target.input.file);
			final json = switch (this.target.overrides) {
				case null: inputJson;
				case inputOverride:
					final value = inputJson.getValue();
					final overrideValue = inputOverride.eval(["value" => value]);
					final file = '${inputJson.pos.file}:${inputJson.pos.min}-${inputJson.pos.max}&${inputOverride}';
					Json.fromDynamic(value.merge(overrideValue), file);
			};

			this.result.push(this.transpileSymbol(json));
		});

		return this.result.join("\n\n");
	}
}
