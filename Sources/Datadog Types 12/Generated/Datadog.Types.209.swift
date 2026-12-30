public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum MonitorNotificationRuleFilter: Hashable, Sendable, JSON.Coded {
        indirect case monitorNotificationRuleFilterTags(Datadog.MonitorNotificationRuleFilterTags)
        indirect case monitorNotificationRuleFilterScope(Datadog.MonitorNotificationRuleFilterScope)
        case other(JSON)
    }
}

extension Datadog.MonitorNotificationRuleFilter {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["tags"]) { return .monitorNotificationRuleFilterTags(try Datadog.MonitorNotificationRuleFilterTags.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["scope"]) { return .monitorNotificationRuleFilterScope(try Datadog.MonitorNotificationRuleFilterScope.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .monitorNotificationRuleFilterTags(let value): try Datadog.MonitorNotificationRuleFilterTags.coder.json(value)
                case .monitorNotificationRuleFilterScope(let value): try Datadog.MonitorNotificationRuleFilterScope.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
