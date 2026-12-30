public import Datadog_Types_1
public import Datadog_Types_3
public import JSON

extension Datadog {
    public enum FindingNotificationRuleRouting: Hashable, Sendable, JSON.Coded {
        indirect case findingNotificationRuleManualRouting(Datadog.FindingNotificationRuleManualRouting)
        indirect case findingNotificationRuleDynamicRouting(Datadog.FindingNotificationRuleDynamicRouting)
        case other(JSON)
    }
}

extension Datadog.FindingNotificationRuleRouting {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["mode", "targets"]) { return .findingNotificationRuleManualRouting(try Datadog.FindingNotificationRuleManualRouting.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["mode", "fallback"]) {
                    return .findingNotificationRuleDynamicRouting(try Datadog.FindingNotificationRuleDynamicRouting.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .findingNotificationRuleManualRouting(let value): try Datadog.FindingNotificationRuleManualRouting.coder.json(value)
                case .findingNotificationRuleDynamicRouting(let value): try Datadog.FindingNotificationRuleDynamicRouting.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
