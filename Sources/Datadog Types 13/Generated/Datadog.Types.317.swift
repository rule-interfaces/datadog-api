public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum NumberFormatUnit: Hashable, Sendable, JSON.Coded {
        indirect case numberFormatUnitCanonical(Datadog.NumberFormatUnitCanonical)
        indirect case numberFormatUnitCustom(Datadog.NumberFormatUnitCustom)
        case other(JSON)
    }
}

extension Datadog.NumberFormatUnit {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("canonical_unit") { return .numberFormatUnitCanonical(try Datadog.NumberFormatUnitCanonical.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom_unit_label") { return .numberFormatUnitCustom(try Datadog.NumberFormatUnitCustom.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .numberFormatUnitCanonical(let value): try Datadog.NumberFormatUnitCanonical.coder.json(value)
                case .numberFormatUnitCustom(let value): try Datadog.NumberFormatUnitCustom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
