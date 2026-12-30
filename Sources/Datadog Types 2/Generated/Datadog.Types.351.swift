public import Datadog_Types_1
public import JSON

extension Datadog {
    public enum CloudWorkloadSecurityAgentRuleActionSetValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int32)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Datadog.CloudWorkloadSecurityAgentRuleActionSetValue {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int32.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int32.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
