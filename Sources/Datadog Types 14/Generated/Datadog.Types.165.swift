public import Datadog_Types_1
public import Datadog_Types_7
public import JSON

extension Datadog {
    public enum SeverityModifierRuleAction: Hashable, Sendable, JSON.Coded {
        indirect case severityModifierRuleSetAction(Datadog.SeverityModifierRuleSetAction)
        indirect case severityModifierRuleShiftAction(Datadog.SeverityModifierRuleShiftAction)
        case other(JSON)
    }
}

extension Datadog.SeverityModifierRuleAction {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("set") { return .severityModifierRuleSetAction(try Datadog.SeverityModifierRuleSetAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shift") { return .severityModifierRuleShiftAction(try Datadog.SeverityModifierRuleShiftAction.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .severityModifierRuleSetAction(let value): try Datadog.SeverityModifierRuleSetAction.coder.json(value)
                case .severityModifierRuleShiftAction(let value): try Datadog.SeverityModifierRuleShiftAction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
