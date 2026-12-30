public import Datadog_Types_1
public import Datadog_Types_7
public import JSON

extension Datadog {
    public enum SecurityMonitoringRuleQuery: Hashable, Sendable, JSON.Coded {
        indirect case securityMonitoringStandardRuleQuery(Datadog.SecurityMonitoringStandardRuleQuery)
        indirect case securityMonitoringSignalRuleQuery(Datadog.SecurityMonitoringSignalRuleQuery)
        case other(JSON)
    }
}

extension Datadog.SecurityMonitoringRuleQuery {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["ruleId"]) { return .securityMonitoringSignalRuleQuery(try Datadog.SecurityMonitoringSignalRuleQuery.coder.parse(json: json)) }
                if json.isObject { return .securityMonitoringStandardRuleQuery(try Datadog.SecurityMonitoringStandardRuleQuery.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .securityMonitoringStandardRuleQuery(let value): try Datadog.SecurityMonitoringStandardRuleQuery.coder.json(value)
                case .securityMonitoringSignalRuleQuery(let value): try Datadog.SecurityMonitoringSignalRuleQuery.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
