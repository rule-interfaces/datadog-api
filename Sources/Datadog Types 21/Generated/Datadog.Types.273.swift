public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_3
public import JSON

extension Datadog {
    public enum HeatgridColorConfig: Hashable, Sendable, JSON.Coded {
        indirect case heatgridGradientCustomColor(Datadog.HeatgridGradientCustomColor)
        indirect case heatgridGradientPresetColor(Datadog.HeatgridGradientPresetColor)
        indirect case heatgridDiscreteCustomColor(Datadog.HeatgridDiscreteCustomColor)
        indirect case heatgridDiscretePresetColor(Datadog.HeatgridDiscretePresetColor)
        case other(JSON)
    }
}

extension Datadog.HeatgridColorConfig {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("gradient") && json["source"] == .string("custom") {
                    return .heatgridGradientCustomColor(try Datadog.HeatgridGradientCustomColor.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("gradient") && json["source"] == .string("preset") {
                    return .heatgridGradientPresetColor(try Datadog.HeatgridGradientPresetColor.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("discrete") && json["source"] == .string("custom") {
                    return .heatgridDiscreteCustomColor(try Datadog.HeatgridDiscreteCustomColor.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("discrete") && json["source"] == .string("preset") {
                    return .heatgridDiscretePresetColor(try Datadog.HeatgridDiscretePresetColor.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .heatgridGradientCustomColor(let value): try Datadog.HeatgridGradientCustomColor.coder.json(value)
                case .heatgridGradientPresetColor(let value): try Datadog.HeatgridGradientPresetColor.coder.json(value)
                case .heatgridDiscreteCustomColor(let value): try Datadog.HeatgridDiscreteCustomColor.coder.json(value)
                case .heatgridDiscretePresetColor(let value): try Datadog.HeatgridDiscretePresetColor.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
