public import Datadog_Types_1
public import Datadog_Types_7
public import JSON

extension Datadog {
    public enum SeverityOverrideAttributes: Hashable, Sendable, JSON.Coded {
        indirect case severityOverrideSet(Datadog.SeverityOverrideSet)
        indirect case severityOverrideClear(Datadog.SeverityOverrideClear)
        case other(JSON)
    }
}

extension Datadog.SeverityOverrideAttributes {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["action"] == .string("set") { return .severityOverrideSet(try Datadog.SeverityOverrideSet.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("clear") { return .severityOverrideClear(try Datadog.SeverityOverrideClear.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .severityOverrideSet(let value): try Datadog.SeverityOverrideSet.coder.json(value)
                case .severityOverrideClear(let value): try Datadog.SeverityOverrideClear.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
